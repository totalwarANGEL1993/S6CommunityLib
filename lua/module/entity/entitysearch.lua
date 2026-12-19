Lib.EntitySearch = Lib.EntitySearch or {};
Lib.EntitySearch.Name = "EntitySearch";
Lib.EntitySearch.Global = {};
Lib.EntitySearch.Local  = {};
Lib.EntitySearch.Shared  = {
    Filters = {
        ["__Default"] = {function(_ID) return true; end, {}},
    },
    Caches = {
        Entity = {},
        Filter = {},
    },
    -- List of categories that can have legal player 0 entities
    NeutralCategories = {
        EntityCategories.AttackableAnimal,
        EntityCategories.AttackableBuilding,
        EntityCategories.CattlePasture,
        EntityCategories.SheepPasture,
    },
};

Lib.Require("comfort/GetPosition");
Lib.Require("comfort/GetDistance");
Lib.Require("core/Core");
Lib.Require("module/entity/EntitySearch_API");
Lib.Register("module/entity/EntitySearch");

-- Global ------------------------------------------------------------------- --

function Lib.EntitySearch.Global:Initialize()
end

function Lib.EntitySearch.Global:OnReportReceived(_ID, ...)
    if _ID == Report.LoadscreenClosed then
        self.LoadscreenClosed = true;
    end
end

-- Local -------------------------------------------------------------------- --

function Lib.EntitySearch.Local:Initialize()
end

function Lib.EntitySearch.Local:OnReportReceived(_ID, ...)
    if _ID == Report.LoadscreenClosed then
        self.LoadscreenClosed = true;
    end
end

-- Shared ------------------------------------------------------------------- --

function Lib.EntitySearch.Shared:CreateFilter(_Identifier, _Function, ...)
    self.Filters[_Identifier] = {_Function, {...}};
end

function Lib.EntitySearch.Shared:DropFilter(_Identifier)
    self.Filters[_Identifier] = nil;
end

function Lib.EntitySearch.Shared:ClearCaches()
    local Turn = math.floor(Logic.GetCurrentTurn());
    -- Cleare stale filter caches
    for key, filter in pairs(self.Caches.Filter) do
        if filter[1] + 16 <= Turn then
            self.Caches.Filter[key] = nil;
        end
    end
    -- Cleare stale entity caches
    for key, filter in pairs(self.Caches.Entity) do
        if filter[1] + 16 <= Turn then
            self.Caches.Entity[key] = nil;
        end
    end
end

function Lib.EntitySearch.Shared:GetRelevantEntities(_FilterName, _PlayerEntitiesOnly)
    local AllEntities = {};
    local PlayerID = string.match(_FilterName, "^hupl_([1-8])_.*");
    if not PlayerID then
        PlayerID = string.match(_FilterName, "^teri_%d+_([1-8])_.*");
    end
    if not PlayerID then
        PlayerID = string.match(_FilterName, "^area_%d+_%d+%.%d+_%d+%.%d+_([1-8])_.*");
    end
    if PlayerID then
        if PlayerID == 0 then
            AllEntities = self:GetNeutralPlayerEntities();
        else
            AllEntities = GetPlayerEntities(PlayerID, 0);
        end
    elseif _PlayerEntitiesOnly then
        AllEntities = Array_Append(self:GetNeutralPlayerEntities());
        for PID = 1, 8 do
            AllEntities = Array_Append(AllEntities, GetPlayerEntities(PID, 0));
        end
    else
        for _, v in pairs(Entities) do
            local IDs = Logic.GetEntitiesOfType(v);
            AllEntities = Array_Append(AllEntities, IDs);
        end
    end
    return AllEntities;
end

function Lib.EntitySearch.Shared:GetNeutralPlayerEntities()
    local AllEntities = {};
    for _,CategoryID in pairs(self.NeutralCategories) do
        local CategoryEntities = self:GetNeutralPlayerEntitiesOfCategory(CategoryID);
        AllEntities = Array_Append(AllEntities, CategoryEntities);
    end
    return AllEntities;
end

function Lib.EntitySearch.Shared:GetNeutralPlayerEntitiesOfCategory(_Category)
    local AllEntities = {};
    for _,TerritoryID in pairs({Logic.GetTerritories()}) do
        local Units;
        local NumLast = 0;
        repeat
            Units = {Logic.GetEntitiesOfCategoryInTerritory(TerritoryID, _Category, 0, NumLast)};
            AllEntities = Array_Append(AllEntities, Units);
            NumLast = NumLast + #Units;
        until #Units == 0;
    end
    return AllEntities;
end

function Lib.EntitySearch.Shared:IterateOverEntities(_Filter, _PlayerEntitiesOnly)
    if _PlayerEntitiesOnly == nil then
        _PlayerEntitiesOnly = false;
    end
    local FilterName = (self.Filters[_Filter] and _Filter) or "__Default";
    local Turn = math.floor(Logic.GetCurrentTurn());
    local ResultList = {};
    local AllEntities;

    -- Clear caches
    self:ClearCaches();

    -- Invoke filter cache
    local FilterCache = self.Caches.Filter[FilterName];
    if FilterCache then
        return FilterCache[2];
    end
    -- Invoke entity cache
    local EntityCache = self.Caches.Entity[FilterName];
    if not EntityCache then
        AllEntities = self:GetRelevantEntities(FilterName, _PlayerEntitiesOnly);
        self.Caches.Entity[FilterName] = {Turn, AllEntities};
    else
        AllEntities = EntityCache[2];
    end
    -- Do actual search and save results in cache
    local Filter = self.Filters[_Filter] or self.Filters["__Default"];
    for i= 1, #AllEntities do
        local ID = AllEntities[i];
        if Filter[1](ID, unpack(Filter[2])) then
            table.insert(ResultList, AllEntities[i]);
        end
    end
    self.Caches.Filter[FilterName] = {Turn, ResultList};
    return ResultList;
end

function Lib.EntitySearch.Shared:SearchEntities(_PlayerID, _WithoutDefeatResistant)
    if _WithoutDefeatResistant == nil then
        _WithoutDefeatResistant = false;
    end
    local Time = math.floor(Logic.GetTime());
    local Key = "hupl_".._PlayerID.."_"..tostring(_WithoutDefeatResistant);

    -- Clear caches
    self:ClearCaches();

    -- If filter doesn't exist, create it
    if not self.Filters[Key] then
        local Filter = self:CreateSearchEntitiesFilter();
        self:CreateFilter(Key, Filter, _PlayerID, _WithoutDefeatResistant);
    end
    -- Return from cache or execute filter
    local Filter = self.Caches.Filter
    if Filter[Key] and Filter[Key][2] and Time - Filter[Key][1] <= 1 then
        return Filter[Key][2];
    end
    return self:IterateOverEntities(Key);
end

function Lib.EntitySearch.Shared:SearchEntitiesByScriptname(_Pattern, _PlayerEntitiesOnly)
    if _PlayerEntitiesOnly == nil then
        _PlayerEntitiesOnly = false;
    end
    local Time = math.floor(Logic.GetTime());
    local Key = "name_".._Pattern;

    -- Clear caches
    self:ClearCaches();

    -- If filter doesn't exist, create it
    if not self.Filters[Key] then
        local Filter = self:CreateSearchEntitiesByScriptnameFilter();
        self:CreateFilter(Key, Filter, _Pattern);
    end
    -- Return from cache or execute filter
    local Filter = self.Caches.Filter
    if Filter[Key] and Filter[Key][2] and Filter[Key][1] +1 > Time then
        return Filter[Key][2];
    end
    return self:IterateOverEntities(Key, _PlayerEntitiesOnly);
end

function Lib.EntitySearch.Shared:SearchEntitiesInArea(_Area, _Position, _PlayerID, _Type, _Category)
    local Time = math.floor(Logic.GetTime());
    local Position = _Position;
    if type(Position) ~= "table" then
        Position = GetPosition(Position);
    end

    -- Clear caches
    self:ClearCaches();

    local a = _Area;
    local x,y = math.floor(Position.X / 100), math.floor(Position.Y / 100);
    local p = _PlayerID;
    local t = _Type;
    local c = _Category;
    local Key = "area_"..a.."_"..x.."_"..y.."_"..p.."_"..t.."_"..c;

    -- If filter doesn't exist, create it
    if not self.Filters[Key] then
        local Filter = self:CreateSearchEntitiesInAreaFilter();
        self:CreateFilter(Key, Filter, _Area, Position, _PlayerID, _Type, _Category);
    end
    -- Return from cache or execute filter
    local Filter = self.Caches.Filter
    if Filter[Key] and Filter[Key][2] and Filter[Key][1] +1 > Time then
        return Filter[Key][2];
    end
    return self:IterateOverEntities(Key);
end

function Lib.EntitySearch.Shared:SearchEntitiesInTerritory(_Territory, _PlayerID, _Type, _Category)
    local Time = math.floor(Logic.GetTime());
    local a = _Territory;
    local p = _PlayerID;
    local t = _Type or "0";
    local c = _Category or "0";
    local Key = "teri_"..a.."_"..p.."_"..t.."_"..c;

    -- Clear caches
    self:ClearCaches();

    -- If filter doesn't exist, create it
    if not self.Filters[Key] then
        local Filter = self:CreateSearchEntitiesInTerritoryFilter();
        self:CreateFilter(Key, Filter, _Territory, _PlayerID, _Type, _Category);
    end
    -- Return from cache or execute filter
    local Filter = self.Caches.Filter
    if Filter[Key] and Filter[Key][2] and Filter[Key][1] +1 > Time then
        return Filter[Key][2];
    end
    return self:IterateOverEntities(Key);
end

function Lib.EntitySearch.Shared:CreateSearchEntitiesFilter()
    return function(_ID, _PlayerID, _WithoutDefeatResistant)
        if _PlayerID and Logic.EntityGetPlayer(_ID) ~= _PlayerID then
            return false;
        end
        if _WithoutDefeatResistant then
            if (Logic.IsBuilding(_ID) or Logic.IsWall(_ID)) and Logic.IsConstructionComplete(_ID) == 0 then
                return false;
            end
            local Type = Logic.GetEntityType(_ID);
            local TypeName = Logic.GetEntityTypeName(Type);
            if TypeName and (string.find(TypeName, "^S_") or string.find(TypeName, "^XD_")) then
                return false;
            end
        end
        return true;
    end
end

function Lib.EntitySearch.Shared:CreateSearchEntitiesByScriptnameFilter()
    return function(_ID, _Pattern)
        local ScriptName = Logic.GetEntityName(_ID);
        if not string.find(ScriptName, _Pattern) then
            return false;
        end
        return true;
    end
end

function Lib.EntitySearch.Shared:CreateSearchEntitiesInAreaFilter()
    return function(_ID, _Area, _Position, _PlayerID, _Type, _Category)
        if _PlayerID and Logic.EntityGetPlayer(_ID) ~= _PlayerID then
            return false;
        end
        if _Type and _Type > 0 and Logic.GetEntityType(_ID) ~= _Type then
            return false;
        end
        if _Category and _Category > 0 and Logic.IsEntityInCategory(_ID, _Category) == 0 then
            return false;
        end
        if GetDistance(_ID, _Position) > _Area then
            return false;
        end
        return true;
    end
end

function Lib.EntitySearch.Shared:CreateSearchEntitiesInTerritoryFilter()
    return function(_ID, _Territory, _PlayerID, _Type, _Category)
        if _PlayerID and Logic.EntityGetPlayer(_ID) ~= _PlayerID then
            return false;
        end
        if _Type and _Type > 0 and Logic.GetEntityType(_ID) ~= _Type then
            return false;
        end
        if _Category and _Category > 0 and Logic.IsEntityInCategory(_ID, _Category) == 0 then
            return false;
        end
        if _Territory and GetTerritoryUnderEntity(_ID) ~= _Territory then
            return false;
        end
        return true;
    end
end

-- -------------------------------------------------------------------------- --

RegisterModule(Lib.EntitySearch.Name);

