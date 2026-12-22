function plotRoute(Rt, day, tracked, events, eventLabels)
%PLOTROUTE Clipper's route from launch to Jupiter, seen from above the plane of Earth's orbit.
%
%   plotRoute(Rt, day, tracked, events, eventLabels)
%
%   Rt           the route table (route.csv): Clipper, Earth, Mars and Jupiter relative to the Sun, AU
%   day          the table's dates (datetime)
%   tracked      logical per row: true where JPL had tracked Clipper (solid), false where it is JPL's prediction (dotted)
%   events       1xK dates of launch, the flybys and arrival
%   eventLabels  1xK names, e.g. "Mars"; the month and year are added
%
arguments
    Rt table
    day (:,1) datetime
    tracked (:,1) logical
    events (1,:) datetime
    eventLabels (1,:) string
end
% What the drawing needs: the paths, the inner planets up to the Earth flyby, and where each event happens
craftXY = [Rt.x Rt.y];
untilEarth = day <= events(3);
earthXY = [Rt.earthX(untilEarth) Rt.earthY(untilEarth)];
marsXY = [Rt.marsX(untilEarth) Rt.marsY(untilEarth)];
jupiterXY = [Rt.jupiterX Rt.jupiterY];
eventXY = interp1(day, craftXY, events, "linear", "extrap");
eventNames = eventLabels + ", " + string(events, "MMM yyyy");
c = vizColors();
figure(Name="plotRoute");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
plot(ax, earthXY(:, 1), earthXY(:, 2), Color=c.ref, LineWidth=1);
plot(ax, marsXY(:, 1), marsXY(:, 2), Color=c.ref, LineWidth=1);
plot(ax, jupiterXY(:, 1), jupiterXY(:, 2), Color=c.ref, LineWidth=1);
% Planet names: Jupiter where its path starts, Earth just inside the bottom of its orbit, Mars just outside the
% bottom-right of its own, both clear of the flyby labels on the upper right
text(ax, jupiterXY(1, 1) + 0.2, jupiterXY(1, 2), "Jupiter", HorizontalAlignment="left", Color=c.ink2);
rE = median(hypot(earthXY(:, 1), earthXY(:, 2)));
rM = median(hypot(marsXY(:, 1), marsXY(:, 2)));
text(ax, 0, -rE + 0.1, "Earth", HorizontalAlignment="center", VerticalAlignment="bottom", Color=c.ink2);
text(ax, rM*cosd(-40) + 0.1, rM*sind(-40), "Mars", HorizontalAlignment="left", Color=c.ink2);
xy = craftXY;
xy(~tracked, :) = NaN;
plot(ax, xy(:, 1), xy(:, 2), Color=c.jpl, LineWidth=2);
predicted = ~tracked;
predicted(find(tracked, 1, "last")) = true;                % start the dotted part where the solid one ends
xy = craftXY;
xy(~predicted, :) = NaN;
plot(ax, xy(:, 1), xy(:, 2), Color=c.jpl, LineWidth=2, LineStyle=":");
plot(ax, 0, 0, "o", MarkerSize=8, MarkerFaceColor=c.sun, MarkerEdgeColor="none");
plot(ax, eventXY(:, 1), eventXY(:, 2), "o", MarkerSize=8, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
% Event labels kept out of the crowded centre: an event inside Mars's orbit on the right goes to a column
% just outside that orbit, joined by a thin leader; one on the left goes above itself; far ones sit beside
rOut = max(hypot(marsXY(:, 1), marsXY(:, 2))) + 0.3;
for k = 1:numel(eventNames)
    p = eventXY(k, :);
    if hypot(p(1), p(2)) > rOut
        al = "left";
        if p(1) < 0, al = "right"; end
        text(ax, p(1) + 0.25*sign(p(1) + eps), p(2), eventNames(k), HorizontalAlignment=al, Color=c.ink);
    elseif p(1) >= 0
        q = [rOut, p(2) + 0.2];
        plot(ax, [p(1) q(1) - 0.05], [p(2) q(2)], Color=c.ref, LineWidth=0.75);
        text(ax, q(1), q(2), eventNames(k), HorizontalAlignment="left", Color=c.ink);
    else
        q = [p(1), p(2) + 0.8];
        plot(ax, [p(1) q(1)], [p(2) + 0.15 q(2) - 0.05], Color=c.ref, LineWidth=0.75);
        text(ax, q(1), q(2), eventNames(k), HorizontalAlignment="center", VerticalAlignment="bottom", Color=c.ink);
    end
end
% name the two line styles beside them: the solid loop below its lowest point, the dotted part three quarters along
solid = craftXY(tracked, :);
[~, i] = min(solid(:, 2));
text(ax, solid(i, 1), solid(i, 2) - 0.15, "tracked by JPL", HorizontalAlignment="center", VerticalAlignment="top", Color=c.ink2);
dotted = craftXY(~tracked, :);
j = round(0.75*size(dotted, 1));
text(ax, dotted(j, 1) + 0.3, dotted(j, 2), "JPL's prediction", HorizontalAlignment="left", Color=c.ink2);
hold(ax, "off");
axis(ax, "equal");
xlabel(ax, "AU (1 AU = Earth's distance from the Sun)");
ylabel(ax, "AU");
title(ax, "Launch, Mars, Earth, Jupiter");
styleAxes(ax, false);
theme(gcf, "light");
end
