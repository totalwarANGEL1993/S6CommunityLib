--- Enables to deactivate multiple AI managing scripts.
---

--- Forbids (or allows) fake consumption of city goods in the
--- city buildings of an AI (e.g. food, clothes, beer, ...).
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotArtificialConsumeGoodsOfPlayer(_PlayerID, _Flag)
end
API.DoNotArtificialConsumeGoodsOfPlayer = DoNotArtificialConsumeGoodsOfPlayer;

--- Forbids (or allows) to restock the storehouse of an AI
--- player with resources (e.g. grain, milk, wool, ...).
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotRestockStorehouseOfPlayer(_PlayerID, _Flag)
end
API.DoNotRestockStorehouseOfPlayer = DoNotRestockStorehouseOfPlayer;

--- Forbids (or allows) to restock explicitly build materials
--- in the storehouse of an AI player.
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotRestockBuildMaterialOfPlayer(_PlayerID, _Flag)
end
API.DoNotRestockBuildMaterialOfPlayer = DoNotRestockBuildMaterialOfPlayer;

--- Forbids (or allows) to automatically empty the storehouse 
--- of an AI player if goods pile up too much.
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotDepleteStorehouseOfPlayer(_PlayerID, _Flag)
end
API.DoNotDepleteStorehouseOfPlayer = DoNotDepleteStorehouseOfPlayer;

--- Forbids (or allows) to remove goods from marketer carts
--- on the marketplace of an AI player.
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotDepleteMarketplaceOfPlayer(_PlayerID, _Flag)
end
API.DoNotDepleteMarketplaceOfPlayer = DoNotDepleteMarketplaceOfPlayer;

--- Forbids (or allows) to start theatre plays in the
--- theatres of an AI player.
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotStartTheatrePlaysForPlayer(_PlayerID, _Flag)
end
API.DoNotStartTheatrePlaysForPlayer = DoNotStartTheatrePlaysForPlayer;

--- Forbids (or allows) to start a festival on an AI player's
--- marketplace (aquiring spouses).
--- @param _PlayerID integer ID of AI player
--- @param _Flag boolean Routine is deactivated
function DoNotStartFestivalForPlayer(_PlayerID, _Flag)
end
API.DoNotStartFestivalForPlayer = DoNotStartFestivalForPlayer;

