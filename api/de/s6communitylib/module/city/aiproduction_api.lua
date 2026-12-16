--- Ermöglicht das Deaktivieren mehrerer KI-Verwaltungsskripte.
---

--- Verhindert (oder erlaubt) den automatischen Konsum von Stadtgütern
--- in den Stadtbauten einer KI.
--- (z. B. Nahrung, Kleidung, Bier, ...)
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotArtificialConsumeGoodsOfPlayer(_PlayerID, _Flag)
end
API.DoNotArtificialConsumeGoodsOfPlayer = DoNotArtificialConsumeGoodsOfPlayer;

--- Verhindert (oder erlaubt) das automatische Nachfüllen des
--- Lagerhauses eines KI-Spielers mit Ressourcen.
--- (z. B. Getreide, Milch, Wolle, ...)
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotRestockStorehouseOfPlayer(_PlayerID, _Flag)
end
API.DoNotRestockStorehouseOfPlayer = DoNotRestockStorehouseOfPlayer;

--- Verhindert (oder erlaubt) das automatische Nachfüllen von
--- Baumaterialien im Lagerhaus eines KI-Spielers.
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotRestockBuildMaterialOfPlayer(_PlayerID, _Flag)
end
API.DoNotRestockBuildMaterialOfPlayer = DoNotRestockBuildMaterialOfPlayer;

--- Verhindert (oder erlaubt) das automatische Leeren des Lagerhauses
--- eines KI-Spielers, wenn sich zu viele Waren ansammeln.
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotDepleteStorehouseOfPlayer(_PlayerID, _Flag)
end
API.DoNotDepleteStorehouseOfPlayer = DoNotDepleteStorehouseOfPlayer;

--- Verhindert (oder erlaubt) das automatische Entfernen von Waren
--- aus den Händlerwagen auf dem Marktplatz eines KI-Spielers.
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotDepleteMarketplaceOfPlayer(_PlayerID, _Flag)
end
API.DoNotDepleteMarketplaceOfPlayer = DoNotDepleteMarketplaceOfPlayer;

--- Verhindert (oder erlaubt) das automatische Starten von
--- Theateraufführungen in den Theatern eines KI-Spielers.
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotStartTheatrePlaysForPlayer(_PlayerID, _Flag)
end
API.DoNotStartTheatrePlaysForPlayer = DoNotStartTheatrePlaysForPlayer;

--- Verhindert (oder erlaubt) das Starten eines Festes auf dem
--- Marktplatz eines KI-Spielers (Erwerb von Ehepartnern).
--- @param _PlayerID integer ID des KI-Spielers
--- @param _Flag boolean Routine ist deaktiviert
function DoNotStartFestivalForPlayer(_PlayerID, _Flag)
end
API.DoNotStartFestivalForPlayer = DoNotStartFestivalForPlayer;

