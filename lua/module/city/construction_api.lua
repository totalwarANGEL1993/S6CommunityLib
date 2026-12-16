Lib.Require("comfort/IsLocalScript");
Lib.Register("module/city/Construction_API");

function UseForceBallistaDistance(_Flag)
    if not IsLocalScript() then
        ExecuteLocal("UseForceBallistaDistance(%s)", tostring(_Flag == true));
    end
    Lib.Construction.AquireContext();
    this.Construction.ForceBallistaDistance = _Flag == true;
    Lib.Construction.ReleaseContext();
end
API.UseForceBallistaDistance = UseForceBallistaDistance;

function CustomRuleConstructBuilding(_PlayerID, _FunctionName, ...)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:CustomRuleConstructBuilding(_PlayerID, _FunctionName, unpack(arg));
    Lib.Construction.ReleaseContext();
    return ID;
end
API.CustomRuleConstructBuilding = CustomRuleConstructBuilding;
API.RestrictBuildingCustomFunction = CustomRuleConstructBuilding;

function CustomRuleConstructRoad(_PlayerID, _FunctionName, ...)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:CustomRuleConstructRoad(_PlayerID, _FunctionName, unpack(arg));
    Lib.Construction.ReleaseContext();
    return ID;
end
API.CustomRuleConstructRoad = CustomRuleConstructRoad;
API.RestrictRoadCustomFunction = CustomRuleConstructRoad;

function CustomRuleConstructWall(_PlayerID, _FunctionName, ...)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:CustomRuleConstructWall(_PlayerID, _FunctionName, unpack(arg));
    Lib.Construction.ReleaseContext();
    return ID;
end
API.CustomRuleConstructWall = CustomRuleConstructWall;

function CustomRuleKnockdownBuilding(_PlayerID, _FunctionName, ...)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:CustomRuleKnockdownBuilding(_PlayerID, _FunctionName, unpack(arg));
    Lib.Construction.ReleaseContext();
    return ID;
end
API.CustomRuleKnockdownBuilding = CustomRuleKnockdownBuilding;
API.ProtectBuildingCustomFunction = CustomRuleKnockdownBuilding;

function WhitelistConstructTypeInArea(_PlayerID, _Type, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructTypeInArea(_PlayerID, _Type, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructTypeInArea = WhitelistConstructTypeInArea;

function WhitelistConstructCategoryInArea(_PlayerID, _Category, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructCategoryInArea(_PlayerID, _Category, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructCategoryInArea = WhitelistConstructCategoryInArea;

function WhitelistConstructTypeInTerritory(_PlayerID, _Type, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructTypeInTerritory(_PlayerID, _Type, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructTypeInTerritory = WhitelistConstructTypeInTerritory;

function WhitelistConstructCategoryInTerritory(_PlayerID, _Category, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructCategoryInTerritory(_PlayerID, _Category, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructCategoryInTerritory = WhitelistConstructCategoryInTerritory;

function BlacklistConstructTypeInArea(_PlayerID, _Type, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructTypeInArea(_PlayerID, _Type, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructTypeInArea = BlacklistConstructTypeInArea;
API.RestrictBuildingTypeInArea = BlacklistConstructTypeInArea;

function BlacklistConstructCategoryInArea(_PlayerID, _Category, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructCategoryInArea(_PlayerID, _Category, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructCategoryInArea = BlacklistConstructCategoryInArea;
API.RestrictBuildingCategoryInArea = BlacklistConstructCategoryInArea;

function BlacklistConstructTypeInTerritory(_PlayerID, _Type, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructTypeInTerritory(_PlayerID, _Type, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructTypeInTerritory = BlacklistConstructTypeInTerritory;
API.RestrictBuildingTypeInTerritory = BlacklistConstructTypeInTerritory;

function BlacklistConstructCategoryInTerritory(_PlayerID, _Category, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructCategoryInTerritory(_PlayerID, _Category, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructCategoryInTerritory = BlacklistConstructCategoryInTerritory;
API.RestrictBuildingCategoryInTerritory = BlacklistConstructCategoryInTerritory;

function WhitelistConstructRoadInArea(_PlayerID, _IsRoad, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructRoadInArea(_PlayerID, _IsRoad, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructRoadInArea = WhitelistConstructRoadInArea;

function WhitelistConstructWallInArea(_PlayerID, _IsWall, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructWallInArea(_PlayerID, _IsWall, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructWallInArea = WhitelistConstructWallInArea;

function WhitelistConstructRoadInTerritory(_PlayerID, _IsRoad, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructRoadInTerritory(_PlayerID, _IsRoad, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructRoadInTerritory = WhitelistConstructRoadInTerritory;

function WhitelistConstructWallInTerritory(_PlayerID, _IsWall, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistConstructWallInTerritory(_PlayerID, _IsWall, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistConstructWallInTerritory = WhitelistConstructWallInTerritory;

function BlacklistConstructRoadInArea(_PlayerID, _IsRoad, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructRoadInArea(_PlayerID, _IsRoad, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructRoadInArea = BlacklistConstructRoadInArea;
API.RestrictStreetInArea = function(_PlayerID, _X, _Y, _Area)
    return BlacklistConstructRoadInArea(_PlayerID, true, _X, _Y, _Area);
end;
API.RestrictTrailInArea = function(_PlayerID, _X, _Y, _Area)
    return BlacklistConstructRoadInArea(_PlayerID, false, _X, _Y, _Area);
end;

function BlacklistConstructWallInArea(_PlayerID, _IsWall, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructWallInArea(_PlayerID, _IsWall, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructWallInArea = BlacklistConstructWallInArea;

function BlacklistConstructRoadInTerritory(_PlayerID, _IsRoad, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructRoadInTerritory(_PlayerID, _IsRoad, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructRoadInTerritory = BlacklistConstructRoadInTerritory;
API.RestrictStreetInTerritory = function(_PlayerID, _Territory)
    return BlacklistConstructRoadInTerritory(_PlayerID, true, _Territory);
end;
API.RestrictTrailInTerritory = function(_PlayerID, _Territory)
    return BlacklistConstructRoadInTerritory(_PlayerID, false, _Territory);
end;

function BlacklistConstructWallInTerritory(_PlayerID, _IsWall, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistConstructWallInTerritory(_PlayerID, _IsWall, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistConstructWallInTerritory = BlacklistConstructWallInTerritory;

function WhitelistKnockdownTypeInArea(_PlayerID, _Type, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistKnockdownTypeInArea(_PlayerID, _Type, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistKnockdownTypeInArea = WhitelistKnockdownTypeInArea;

function WhitelistKnockdownCategoryInArea(_PlayerID, _Category, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistKnockdownCategoryInArea(_PlayerID, _Category, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistKnockdownCategoryInArea = WhitelistKnockdownCategoryInArea;

function WhitelistKnockdownTypeInTerritory(_PlayerID, _Type, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistKnockdownTypeInTerritory(_PlayerID, _Type, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistKnockdownTypeInTerritory = WhitelistKnockdownTypeInTerritory;

function WhitelistKnockdownCategoryInTerritory(_PlayerID, _Category, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:WhitelistKnockdownCategoryInTerritory(_PlayerID, _Category, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.WhitelistKnockdownCategoryInTerritory = WhitelistKnockdownCategoryInTerritory;

function BlacklistKnockdownTypeInArea(_PlayerID, _Type, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistKnockdownTypeInArea(_PlayerID, _Type, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistKnockdownTypeInArea = BlacklistKnockdownTypeInArea;
API.ProtectBuildingTypeInArea = BlacklistKnockdownTypeInArea;

function BlacklistKnockdownCategoryInArea(_PlayerID, _Category, _X, _Y, _Area)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistKnockdownCategoryInArea(_PlayerID, _Category, _X, _Y, _Area);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistKnockdownCategoryInArea = BlacklistKnockdownCategoryInArea;
API.ProtectBuildingCategoryInArea = BlacklistKnockdownCategoryInArea;

function BlacklistKnockdownTypeInTerritory(_PlayerID, _Type, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistKnockdownTypeInTerritory(_PlayerID, _Type, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistKnockdownTypeInTerritory = BlacklistKnockdownTypeInTerritory;
API.ProtectBuildingTypeInTerritory = BlacklistKnockdownTypeInTerritory;

function BlacklistKnockdownCategoryInTerritory(_PlayerID, _Category, _Territory)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    local ID = this:BlacklistKnockdownCategoryInTerritory(_PlayerID, _Category, _Territory);
    Lib.Construction.ReleaseContext();
    return ID;
end
API.BlacklistKnockdownCategoryInTerritory = BlacklistKnockdownCategoryInTerritory;
API.ProtectBuildingCategoryInTerritory = BlacklistKnockdownCategoryInTerritory;

function DeleteFromProtectionList(_ID)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    this:UnlistKnockdown(_ID);
    Lib.Construction.ReleaseContext();
end
API.DeleteProtection = DeleteFromProtectionList;
API.DeleteFromProtectionList = DeleteFromProtectionList;

function DeleteFromRestrictionList(_ID)
    assert(not IsLocalScript(), "Can not be used in local script!");
    Lib.Construction.AquireContext();
    this:UnlistConstruction(_ID);
    Lib.Construction.ReleaseContext();
end
API.DeleteRestriction = DeleteFromRestrictionList;
API.DeleteFromRestrictionList = DeleteFromRestrictionList;

