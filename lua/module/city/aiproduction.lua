Lib.AIProduction = Lib.AIProduction or {};
Lib.AIProduction.Name = "AIProduction";
Lib.AIProduction.Global = {
    PlayerData = {},
};
Lib.AIProduction.Local  = {};

Lib.Require("module/city/AIProduction_API");
Lib.Register("module/city/AIProduction");

-- -------------------------------------------------------------------------- --
-- Global

-- Global initalizer method
function Lib.AIProduction.Global:Initialize()
    if not self.IsInstalled then
        for PlayerID = 1, 8 do
            self.PlayerData[PlayerID] = {};
        end

        -- Garbage collection
        Lib.AIProduction.Local = nil;
    end
    self.IsInstalled = true;
end

function Lib.AIProduction.Global:OverwriteManager()
    ManageNPCPlayersProduction = function(_PlayerID, _GoodBlackList)
        if not this.PlayerData[_PlayerID] then
            return;
        end
        Lib.AIProduction.AquireContext();
        this:FillPlayersOutstock(_PlayerID);
        if Logic.GetTime() % 10 == _PlayerID then
            local CityBuildings = {Logic.GetPlayerEntitiesInCategory(_PlayerID, EntityCategories.CityBuilding)};
            for i= 1, #CityBuildings do
                this:ManageBuildingOutstock(_PlayerID, CityBuildings[i], _GoodBlackList);
                this:ManageStorehoseResources(_PlayerID, CityBuildings[i], _GoodBlackList);
            end
            this:ManageStorehouseDisposal(_PlayerID, _GoodBlackList);
            this:ManageMarketplaceDisposal(_PlayerID, _GoodBlackList);
            this:ManageBuildingResources(_PlayerID, _GoodBlackList);
            this:ManageSpouseAttraction(_PlayerID, _GoodBlackList);
        end
        Lib.Construction.ReleaseContext();
    end
end

function Lib.AIProduction.Global:FillPlayersOutstock(_PlayerID)
    if not self.PlayerData[_PlayerID].OutstocksInitialized then
        FillOutStocksOfPlayer(_PlayerID);
        self.PlayerData[_PlayerID].OutstocksInitialized = true;
    end
end

function Lib.AIProduction.Global:ManageBuildingOutstock(_PlayerID, _EntityID, _GoodBlackList)
    local ProducedGoodType = Logic.GetBuildingProduct(_EntityID);
    if Logic.GetGoodCategoryForGoodType(ProducedGoodType) ~= GoodCategories.GC_Weapon then
        local NumberOfGoodTypes = Logic.GetNumberOfGoodTypesOnOutStock(_EntityID);
        if NumberOfGoodTypes ~= nil then
            for i = 0, NumberOfGoodTypes-1 do
                if Logic.GetEntityType(_EntityID) == Entities.B_Theatre then
                    if not self.PlayerData[_PlayerID].ForbidTheatrePlay then
                        if Logic.CanStartTheatrePlay(_EntityID) then
                            Logic.StartTheatrePlay(_EntityID);
                        end
                    end
                else
                    if not self.PlayerData[_PlayerID].ForbidArtificialConsumption then
                        local GoodType = Logic.GetGoodTypeOnOutStockByIndex(_EntityID, i);
                        local Amount = Logic.GetAmountOnOutStockByIndex(_EntityID, i);
                        if Amount > 8 then
                            Logic.RemoveGoodFromStock(_EntityID, GoodType, 2, false);
                        end
                    end
                end
            end
        end
    end
end

function Lib.AIProduction.Global:ManageStorehoseResources(_PlayerID, _EntityID, _GoodBlackList)
    local ProducedGoodType = Logic.GetBuildingProduct(_EntityID);
    if Logic.GetGoodCategoryForGoodType(ProducedGoodType) ~= GoodCategories.GC_Weapon then
        local NeededResouces = {Logic.GetBuildingRequiredResources(_EntityID)};
        if not self.PlayerData[_PlayerID].ForbidRestockStorehouse then
            for i=1, #NeededResouces, 2 do
                local NeededGoodType = NeededResouces[i];
                if  Logic.GetGoodCategoryForGoodType(NeededGoodType) == GoodCategories.GC_Resource
                and CanGoodBeAdded(_PlayerID, NeededGoodType, _GoodBlackList) then
                    local AmountInPlayersStock = GetPlayerGoodsInSettlement(NeededGoodType, _PlayerID);
                    if AmountInPlayersStock <= 2 then
                        AddGood(NeededGoodType, 2, _PlayerID);
                    end
                end
            end
        end
    end
end

function Lib.AIProduction.Global:ManageStorehouseDisposal(_PlayerID, _GoodBlackList)
    local StorehouseID = Logic.GetStoreHouse(_PlayerID);
    local NumberOfGoodTypes = Logic.GetNumberOfGoodTypesOnOutStock(StorehouseID);
    if NumberOfGoodTypes ~= nil then
        if not self.PlayerData[_PlayerID].ForbidDepleteStorehouse then
            for i = 0, NumberOfGoodTypes-1 do
                local GoodType = Logic.GetGoodTypeOnOutStockByIndex(StorehouseID, i);
                local Amount = Logic.GetAmountOnOutStockByIndex(StorehouseID, i);
                local Threshold = (GoodType ~= Goods.G_Gold and 120) or 550;
                if Amount >= Threshold then
                    for j= 1, Amount - Threshold do
                        Logic.RemoveGoodFromStock(StorehouseID, GoodType, 1, false);
                    end
                end
            end
        end
    end
end

function Lib.AIProduction.Global:ManageMarketplaceDisposal(_PlayerID, _GoodBlackList)
    local MarketSlots = {Logic.GetPlayerEntities(_PlayerID, Entities.B_Marketslot, 5,0)};
    if not self.PlayerData[_PlayerID].ForbidDepleteMarketplace then
        for i=2, #MarketSlots do
            local MarketSlotID = MarketSlots[i];
            local NumberOfGoodTypes = Logic.GetNumberOfGoodTypesOnOutStock(MarketSlotID);
            for j = 0, NumberOfGoodTypes-1 do
                local GoodType = Logic.GetGoodTypeOnOutStockByIndex(MarketSlotID,j);
                local Amount = Logic.GetAmountOnOutStockByIndex(MarketSlotID, j);
                if Amount > 0 then
                    Logic.RemoveGoodFromStock(MarketSlotID, GoodType, 1, false);
                end
            end
        end
    end
end

function Lib.AIProduction.Global:ManageBuildingResources(_PlayerID, _GoodBlackList)
    if not self.PlayerData[_PlayerID].ForbidRestockMaterial then
        local ResourceTypes = {Goods.G_Wood, Goods.G_Stone, Goods.G_Gold};
        local ResourceCount = {20, 20, 500};
        for i= 1, #ResourceTypes do
            local InSettlement = GetPlayerGoodsInSettlement(Goods.G_Wood, _PlayerID);
            if  CanGoodBeAdded(_PlayerID, Goods.G_Wood, _GoodBlackList)
            and InSettlement < ResourceCount[i] then
                for j= 1, ResourceCount[i] - InSettlement do
                    AddGood(ResourceTypes[j], 1, _PlayerID);
                end
            end
        end
    end
end

function Lib.AIProduction.Global:ManageSpouseAttraction(_PlayerID, _GoodBlackList)
    if not self.PlayerData[_PlayerID].ForbidFestival then
        if GetPlayerCategoryType(_PlayerID) == PlayerCategories.City then
            if Logic.GetTime() > 200 and Logic.GetTime() % 500 == _PlayerID then
                AddGood(Goods.G_Gold, 500, _PlayerID);
                Logic.StartFestival(_PlayerID, 0);
            end
        end
    end
end

-- -------------------------------------------------------------------------- --
-- Local

-- Local initalizer method
function Lib.AIProduction.Local:Initialize()
    if not self.IsInstalled then
        Lib.AIProduction.Global = nil;
    end
    self.IsInstalled = true;
end

-- -------------------------------------------------------------------------- --

RegisterModule(Lib.AIProduction.Name);

