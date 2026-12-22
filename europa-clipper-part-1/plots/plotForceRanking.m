function plotForceRanking(names, kmOff)
%PLOTFORCERANKING How far Clipper ends up if each force is left out of an 87-day run, largest first.
%
%   plotForceRanking(names, kmOff)
%
%   names   Kx1 force names ("Jupiter", "sunlight", ...)
%   kmOff   Kx1 distance between the run with every force and the run without that one, at the end (km)
%
%   Example: plotForceRanking(["Jupiter"; "sunlight"; "Moon"], [2775; 762; 5])
arguments
    names (:,1) string
    kmOff (:,1) double
end
c = vizColors();
[kmOff, i] = sort(kmOff, "ascend");       % largest at the top of a horizontal bar chart
names = names(i);
figure(Name="plotForceRanking");   % its own figure, so it never draws into another chapter's axes
ax = axes;
barh(ax, kmOff, 0.6, FaceColor=c.mine, EdgeColor="none");
hold(ax, "on");
for k = 1:numel(kmOff)
    text(ax, kmOff(k)*1.15, k, fmtKm(kmOff(k)) + " km", Color=c.ink);    % the value at the bar's tip
end
hold(ax, "off");
ax.XScale = "log";
xlim(ax, [0.5 3e4]);
xticks(ax, [1 100 1e4]);
xticklabels(ax, ["1" "100" "10,000"]);
yticks(ax, 1:numel(names));
yticklabels(ax, names);
xlabel(ax, "km off after 87 days, if left out (log scale)");
title(ax, "After the Sun, " + names(end) + " moves Clipper most, then " + names(end - 1));
styleAxes(ax);
ax.YGrid = "off";
theme(gcf, "light");
end
