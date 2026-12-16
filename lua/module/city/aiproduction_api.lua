Lib.Require("comfort/IsLocalScript");
Lib.Register("module/city/AIProduction_API");

function DoNotArtificialConsumeGoodsOfPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidArtificialConsumption = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotArtificialConsumeGoodsOfPlayer = DoNotArtificialConsumeGoodsOfPlayer;

function DoNotRestockStorehouseOfPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidRestockStorehouse = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotRestockStorehouseOfPlayer = DoNotRestockStorehouseOfPlayer;

function DoNotRestockBuildMaterialOfPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidRestockMaterial = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotRestockBuildMaterialOfPlayer = DoNotRestockBuildMaterialOfPlayer;

function DoNotDepleteStorehouseOfPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidDestockStorehouse = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotDepleteStorehouseOfPlayer = DoNotDepleteStorehouseOfPlayer;

function DoNotDepleteMarketplaceOfPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidDepleteMarketplace = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotDepleteMarketplaceOfPlayer = DoNotDepleteMarketplaceOfPlayer;

function DoNotStartTheatrePlaysForPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidTheatrePlay = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotStartTheatrePlaysForPlayer = DoNotStartTheatrePlaysForPlayer;

function DoNotStartFestivalForPlayer(_PlayerID, _Flag)
    Lib.AIProduction.AquireContext();
    if this.PlayerData[_PlayerID] then
        this.PlayerData[_PlayerID].ForbidFestival = _Flag == true;
    end
    Lib.AIProduction.ReleaseContext();
end
API.DoNotStartFestivalForPlayer = DoNotStartFestivalForPlayer;

