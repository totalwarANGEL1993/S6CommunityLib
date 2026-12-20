Lib.Require("comfort/IsLocalScript");
Lib.Register("module/entity/EntitySelection_API");

function DisableReleaseThieves(_Flag)
    if not IsLocalScript() then
        ExecuteLocal([[DisableReleaseThieves(%s)]], tostring(_Flag));
        return;
    end
    Lib.EntitySelection.Local.ThiefRelease = not _Flag;
end
API.DisableReleaseThieves = DisableReleaseThieves;

function DisableReleaseSiegeEngines(_Flag)
    if not IsLocalScript() then
        ExecuteLocal([[DisableReleaseSiegeEngines(%s)]], tostring(_Flag));
        return;
    end
    Lib.EntitySelection.Local.SiegeEngineRelease = not _Flag;
end
API.DisableReleaseSiegeEngines = DisableReleaseSiegeEngines;

function DisableReleaseSoldiers(_Flag)
    if not IsLocalScript() then
        ExecuteLocal([[DisableReleaseSoldiers(%s)]], tostring(_Flag));
        return;
    end
    Lib.EntitySelection.Local.MilitaryRelease = not _Flag;
end
API.DisableReleaseSoldiers = DisableReleaseSoldiers;

