function plotWingTurnResult(altTypical, altShiny, altJ, altOd100, withinKm, crTurn)
%PLOTWINGTURNRESULT With the wing turn, my Earth-flyby heights against JPL's prediction.
%
%   plotWingTurnResult(altTypical, altShiny, altJ, altOd100, withinKm, crTurn)
%
%   altTypical, altShiny   my closest-approach heights (km) at the two cell cases
%   altJ                   JPL's late-September prediction (km)
%   altOd100               JPL's first fit with tracking after the flyby (km)
%   withinKm               the larger of my two gaps to JPL, rounded (km), for the title
%   crTurn                 the push factor fitted just before the turn, for the subtitle
%
%   Example: plotWingTurnResult(3357, 3183, 3227, 3229, 130, 1.12)
arguments
    altTypical (1,1) double
    altShiny (1,1) double
    altJ (1,1) double
    altOd100 (1,1) double
    withinKm (1,1) double
    crTurn (1,1) double
end
c = vizColors();
figure(Name="plotWingTurnResult");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
fill(ax, [0.85 1.15 1.15 0.85], [altShiny altShiny altTypical altTypical], hex2rgb(c.mine), FaceAlpha=0.12, EdgeColor="none");
plot(ax, [0.7 1.3], altJ*[1 1], Color=c.jpl, LineWidth=2);
plot(ax, 1, altTypical, "o", MarkerSize=9, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, 1, altShiny, "o", MarkerSize=9, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, 1.22, altOd100, "d", MarkerSize=9, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
text(ax, 1.38, altTypical, sprintf("typical cells: %s km (%+.0f)", fmtKm(altTypical), altTypical - altJ), Color=c.ink);
text(ax, 1.38, altShiny, sprintf("shiniest cells: %s km (%+.0f)", fmtKm(altShiny), altShiny - altJ), Color=c.ink);
text(ax, 1.38, altJ - 4, "JPL's prediction: " + fmtKm(altJ) + " km", VerticalAlignment="top", Color=c.ink);
text(ax, 1.38, altJ + 4, ["JPL's first fit after the flyby: " + fmtKm(altOd100) + " km" "(a forward prediction, not yet the reconstruction)"], VerticalAlignment="bottom", Color=c.ink);
hold(ax, "off");
xlim(ax, [0.6 3.2]);
ylim(ax, [altShiny - 60, altTypical + 60]);
yt = ceil((altShiny - 60)/50)*50:50:(altTypical + 60);
yticks(ax, yt);
yticklabels(ax, string(arrayfun(@fmtKm, yt, UniformOutput=false)));
xticks(ax, []);
ylabel(ax, "km above Earth's surface at closest approach");
title(ax, sprintf("With the wing turn my prediction is within about %d km of JPL's pass", withinKm));
subtitle(ax, sprintf("starting from the push I fitted just before the turn, %.2f", crTurn), Color=c.ink2);
styleAxes(ax);
ax.XGrid = "off";
ax.XColor = "none";
theme(gcf, "light");
end
