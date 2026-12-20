Lib.Require("comfort/IsLocalScript");
Lib.Register("module/city/AIProduction_API");

function DoNotArtificialConsumeGoodsOfPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidArtificialConsumption = _Flag == true;
    end
end
API.DoNotArtificialConsumeGoodsOfPlayer = DoNotArtificialConsumeGoodsOfPlayer;

function DoNotRestockStorehouseOfPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidRestockStorehouse = _Flag == true;
    end
end
API.DoNotRestockStorehouseOfPlayer = DoNotRestockStorehouseOfPlayer;

function DoNotRestockBuildMaterialOfPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidRestockMaterial = _Flag == true;
    end
end
API.DoNotRestockBuildMaterialOfPlayer = DoNotRestockBuildMaterialOfPlayer;

function DoNotDepleteStorehouseOfPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidDestockStorehouse = _Flag == true;
    end
end
API.DoNotDepleteStorehouseOfPlayer = DoNotDepleteStorehouseOfPlayer;

function DoNotDepleteMarketplaceOfPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidDepleteMarketplace = _Flag == true;
    end
end
API.DoNotDepleteMarketplaceOfPlayer = DoNotDepleteMarketplaceOfPlayer;

function DoNotStartTheatrePlaysForPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidTheatrePlay = _Flag == true;
    end
end
API.DoNotStartTheatrePlaysForPlayer = DoNotStartTheatrePlaysForPlayer;

function DoNotStartFestivalForPlayer(_PlayerID, _Flag)
    _PlayerID = math.floor(_PlayerID);
    assert(not IsLocalScript());
    assert(_PlayerID >= 1 and _PlayerID <= 8);
    if Lib.AIProduction.Global.PlayerData[_PlayerID] then
        Lib.AIProduction.Global.PlayerData[_PlayerID].ForbidFestival = _Flag == true;
    end
end
API.DoNotStartFestivalForPlayer = DoNotStartFestivalForPlayer;

