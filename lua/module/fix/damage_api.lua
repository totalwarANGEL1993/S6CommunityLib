Lib.Require("comfort/IsLocalScript");
Lib.Register("module/fix/Damage_API");

function SetEntityTypeDamage(_Type, _Damage, ...)
    assert(not IsLocalScript());
    assert(type(_Damage) == "number");
    local Categories = {...};

    Lib.Damage.Global.EntityTypeDamage[_Type] = Lib.Damage.Global.EntityTypeDamage[_Type] or {};
    if #Categories ~= 0 then
        for i= 1, #Categories do
            Lib.Damage.Global.EntityTypeDamage[_Type][Categories[i]] = _Damage;
        end
    else
        Lib.Damage.Global.EntityTypeDamage[_Type][0] = _Damage;
    end
end
API.SetEntityTypeDamage = SetEntityTypeDamage;

function SetEntityNameDamage(_Name, _Damage, ...)
    assert(not IsLocalScript());
    assert(type(_Damage) == "number");
    local Categories = {...};

    Lib.Damage.Global.EntityNameDamage[_Name] = Lib.Damage.Global.EntityNameDamage[_Name] or {};
    if #Categories ~= 0 then
        for i= 1, #Categories do
            Lib.Damage.Global.EntityNameDamage[_Name][Categories[i]] = _Damage;
        end
    else
        Lib.Damage.Global.EntityNameDamage[_Name][0] = _Damage;
    end
end
API.SetEntityNameDamage = SetEntityNameDamage;

function SetEntityTypeArmor(_Type, _Armor)
    assert(not IsLocalScript());
    assert(type(_Armor) == "number");
    Lib.Damage.Global.EntityTypeArmor[_Type] = _Armor;
end
API.SetEntityTypeArmor = SetEntityTypeArmor;

function SetEntityNameArmor(_Name, _Armor)
    assert(not IsLocalScript());
    assert(type(_Armor) == "number");
    Lib.Damage.Global.EntityNameArmor[_Name] = _Armor;
end
API.SetEntityNameArmor = SetEntityNameArmor;

function SetTerritoryBonus(_PlayerID, _Bonus)
    assert(not IsLocalScript());
    assert(type(_Bonus) == "number", "The territory bonus must be a number!");
    Lib.Damage.Global.TerritoryBonus[_PlayerID] = _Bonus or 1;
end
API.SetTerritoryBonus = SetTerritoryBonus;

function SetHeightModifier(_PlayerID, _Bonus)
    assert(not IsLocalScript());
    assert(type(_Bonus) == "number", "The hight modifier must be a number!");
    Lib.Damage.Global.HeightModifier[_PlayerID] = _Bonus or 1;
end
API.SetHeightModifier = SetHeightModifier;

function IsInvulnerable(_Entity)
    local Result = false;
    if not IsLocalScript() then
        Result = Lib.Damage.Global.InvulnerableList[GetID(_Entity)] ~= nil;
    end
    return Result;
end
API.IsInvulnerable = IsInvulnerable;

