function [t, X, source] = clipState(S, name)
%CLIPSTATE One named state of Clipper from the states table.
%
%   [t, X, source] = clipState(S, name)
%
%   S        the table from clipRead("states.csv")
%   name     the row's name, e.g. "od042_seed"
%   t        its epoch, TDB s past J2000
%   X        6x1 state: position (km) over velocity (km/s), J2000 axes, from the row's centre
%   source   the row's source text (which JPL file it was read from)
%
%   Errors with clipState:unknownName if no row has that name.
%
%   Example: [t0, X0] = clipState(clipRead("states.csv"), "od042_seed");
arguments
    S table
    name (1,1) string
end
k = find(S.name == name, 1);
if isempty(k)
    error("clipState:unknownName", "No state named %s.", name)
end
t = S.et(k);
X = [S.x(k); S.y(k); S.z(k); S.vx(k); S.vy(k); S.vz(k)];
source = S.source(k);
end
