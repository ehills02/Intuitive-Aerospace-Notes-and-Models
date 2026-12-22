function el = clipElements(r, v, mu)
%CLIPELEMENTS Size and shape of a two-body orbit from one state.
%
%   el = clipElements(r, v, mu)
%
%   r    3x1 position (km)
%   v    3x1 velocity (km/s)
%   mu   gravitational parameter of the central body (km^3/s^2)
%   el   struct: a (semi-major axis, km), e (eccentricity), q (closest distance, km),
%        Q (farthest distance, km; Inf if the orbit is open), eps (specific energy, km^2/s^2)
%
%   Example: el = clipElements([7000;0;0], [0;7.5;0], 398600);
arguments
    r (3,1) double
    v (3,1) double
    mu (1,1) double {mustBePositive}
end
h = cross(r, v);
p = dot(h, h)/mu;                          % semi-latus rectum
ev = ((dot(v, v) - mu/norm(r))*r - dot(r, v)*v)/mu;   % eccentricity vector
e = norm(ev);
el.e = e;
el.q = p/(1 + e);
el.a = p/(1 - e^2);
if e < 1
    el.Q = p/(1 - e);
else
    el.Q = Inf;
end
el.eps = dot(v, v)/2 - mu/norm(r);
end
