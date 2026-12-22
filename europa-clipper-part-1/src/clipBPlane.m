function bp = clipBPlane(r, v, mu)
%CLIPBPLANE Where a flyby is aimed: the B-plane of a hyperbolic state.
%
%   bp = clipBPlane(r, v, mu)
%
%   r, v   position (km) and velocity (km/s) of the craft relative to the planet, J2000 axes (3x1)
%   mu     planet's gravitational parameter (km^3/s^2)
%   bp     struct: S (unit direction of the incoming asymptote), T = S x z / |S x z|, R = S x T,
%          BdotT, BdotR (km: the aim point in the plane through the planet normal to S),
%          b (km, miss distance), vinf (km/s, speed far from the planet)
%
%   The state is turned into a two-body hyperbola, so the answer is the same for any point on it.
%
%   Example: bp = clipBPlane([1e5;0;0], [-8;1;0], 42828);
arguments
    r (3,1) double
    v (3,1) double
    mu (1,1) double {mustBePositive}
end
eps0 = dot(v, v)/2 - mu/norm(r);
if eps0 <= 0
    error("clip:notHyperbolic", "The state is not on an open orbit (energy %.3g km^2/s^2).", eps0)
end
vinf = sqrt(2*eps0);
hv = cross(r, v);
h = norm(hv);
hh = hv/h;
ev = cross(v, hv)/mu - r/norm(r);           % eccentricity vector
e = norm(ev);
p = ev/e;                                   % toward periapsis
q = cross(hh, p);
% On the way in, the velocity at true anomaly -nu is k*(-sin(-nu), e + cos(nu)) in (p, q); the asymptote is nu = acos(-1/e).
S = (sqrt(e^2 - 1)/e*p + (e - 1/e)*q)/sqrt(e^2 - 1);
b = h/vinf;                                 % miss distance
B = b*cross(S, hh);                         % from the planet to the asymptote, normal to S
T = cross(S, [0;0;1]);
T = T/norm(T);
R = cross(S, T);
bp = struct(S=S, T=T, R=R, BdotT=dot(B, T), BdotR=dot(B, R), b=b, vinf=vinf);
end
