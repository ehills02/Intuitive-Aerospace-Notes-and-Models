function [x, y] = clipOrbitPoints(q, Q)
%CLIPORBITPOINTS Points on an orbit drawn from its closest and farthest distance, far point on the right.
%
%   [x, y] = clipOrbitPoints(q, Q)
%
%   q, Q   closest and farthest distance from the focus (any length unit, 0 < q <= Q)
%   x, y   401 points of the closed ellipse (both extreme points included), the focus at the origin, the far point at (Q, 0)
%
%   Example: [x, y] = clipOrbitPoints(1, 2.7); plot(x, y); axis equal
arguments
    q (1,1) double {mustBePositive}
    Q (1,1) double {mustBeGreaterThanOrEqual(Q, q)}
end
a = (q + Q)/2;
e = (Q - q)/(Q + q);
nu = linspace(0, 2*pi, 401);                 % true anomaly
r = a*(1 - e^2)./(1 + e*cos(nu));            % distance from the focus
x = -r.*cos(nu);                             % turned half a revolution so the far point is on the right
y = -r.*sin(nu);
end
