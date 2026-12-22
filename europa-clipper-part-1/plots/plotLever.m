function plotLever(dayAfter, sepKm, earthRadii)
%PLOTLEVER A flyby is a lever: two runs 1 km apart before Mars, a month later and at Earth.
%
%   plotLever(dayAfter, sepKm, earthRadii)
%
%   dayAfter    1xN days after Mars's closest approach (0 to 30)
%   sepKm       1xN distance between the two runs on those days (km)
%   earthRadii  1x2 how far the aim point at Earth moves (Earth radii), for a 1 km nudge sideways and south
%
%   Example: plotLever(0:30, logspace(1, 3, 31), [7 11])
arguments
    dayAfter (1,:) double
    sepKm (1,:) double
    earthRadii (1,2) double
end
c = vizColors();
figure(Name="plotLever");   % its own figure, so it never draws into another chapter's axes
tl = tiledlayout(1, 2, TileSpacing="loose");
ax = nexttile(tl);
semilogy(ax, dayAfter, sepKm, Color=c.mine, LineWidth=2);
hold(ax, "on");
pick = [find(dayAfter == 1, 1) numel(dayAfter)];
plot(ax, dayAfter(pick), sepKm(pick), "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
% the rising curve: labels below and to the right of each point, never on the line above
text(ax, dayAfter(pick(1)) + 1, sepKm(pick(1))*0.7, sprintf("%.0f km after 1 day", sepKm(pick(1))), ...
    VerticalAlignment="top", Color=c.ink);
text(ax, dayAfter(pick(2)) - 0.8, sepKm(pick(2))*1.25, sprintf("about %s km after 30 days", fmtKm(round(sepKm(pick(2)), -1))), ...
    HorizontalAlignment="right", VerticalAlignment="bottom", Color=c.ink);       % just above-left of the end, clear of the curve
hold(ax, "off");
xlim(ax, [0 31]);
ylim(ax, [1 4000]);
yticks(ax, [1 10 100 1000]);
yticklabels(ax, ["1" "10" "100" "1,000"]);
xlabel(ax, "days after closest approach to Mars");
ylabel(ax, "km between the two runs");
title(ax, "Near Mars");
styleAxes(ax);
ax = nexttile(tl);
b = bar(ax, earthRadii, 0.5, FaceColor=c.mine, EdgeColor="none");
b.BaseLine.Color = c.ink2;
for k = 1:2
    text(ax, k, earthRadii(k), sprintf("%.0f", earthRadii(k)), HorizontalAlignment="center", ...
        VerticalAlignment="bottom", Color=c.ink);
end
xticklabels(ax, ["sideways" "south"]);
xlabel(ax, "direction of the 1 km nudge");
ylabel(ax, "Earth radii off target");
ylim(ax, [0 1.2*max(earthRadii)]);
title(ax, "At Earth, 21 months on");
styleAxes(ax);
ax.XGrid = "off";
title(tl, "1 km apart three days before Mars", Color=c.ink);
theme(gcf, "light");
end
