function pc = clipPatchedConic(rel, near, planet, mu, muSun)
%CLIPPATCHEDCONIC What a flyby does to the craft's speed around the Sun (patched conics).
%
%   pc = clipPatchedConic(rel, near, planet, mu, muSun)
%
%   rel      table, craft relative to the planet in steps of minutes (columns jd, x, y, z, vx, vy, vz; km, km/s)
%   near     table, the same in steps of seconds around closest approach
%   planet   table, the planet relative to the Sun (same columns), within a day of closest approach
%   mu       planet's gravitational parameter (km^3/s^2)
%   muSun    Sun's gravitational parameter (km^3/s^2)
%
%   Close to the planet the Sun pulls on the craft and the planet almost alike, so
%   relative to the planet the craft leaves about as fast as it arrived: its speed
%   at the edge of the sphere of influence, v_inf, is nearly the same going in and
%   out, and only the direction turns.
%   The planet's own velocity V adds to it, so the speed around the Sun is |V + v_inf|,
%   before and after. pc has: rp (km), jdCA, vinfIn, vinfOut (km/s), turnDeg, VPlanet (3x1),
%   vSunBefore, vSunAfter, dvSun (km/s), vInVec, vOutVec (3x1 km/s), soiKm, sampleIn, sampleOut (rows used).
%
%   The sphere of influence is d (mu/muSun)^(2/5), d = the planet's Sun distance at closest
%   approach. v_inf is taken at the last sample outside it before closest approach and the
%   first after.
%
%   Example: pc = clipPatchedConic(rel, near, planet, 398600, 1.327e11);
arguments
    rel table
    near table
    planet table
    mu (1,1) double {mustBePositive}
    muSun (1,1) double {mustBePositive}
end
% Closest approach: the smallest distance in the fine table, polished with a parabola through three samples.
rn = vecnorm(near{:,["x" "y" "z"]}, 2, 2);
k = find(rn == min(rn), 1);
y0 = rn(k-1);  y1 = rn(k);  y2 = rn(k+1);
s = 0.5*(y0 - y2)/(y0 - 2*y1 + y2);
rp = y1 - 0.25*(y0 - y2)*s;
jdCA = near.jd(k) + s*(near.jd(2) - near.jd(1));
% The planet's velocity and Sun distance at closest approach (linear between table rows).
V = interp1(planet.jd, planet{:,["vx" "vy" "vz"]}, jdCA).';
dSun = norm(interp1(planet.jd, planet{:,["x" "y" "z"]}, jdCA));
soi = dSun*(mu/muSun)^0.4;                   % Laplace sphere of influence
% v_inf at the last sample outside the sphere before closest approach and the first one after.
rr = vecnorm(rel{:,["x" "y" "z"]}, 2, 2);
i0 = find(rel.jd < jdCA & rr >= soi, 1, "last");
i1 = find(rel.jd > jdCA & rr >= soi, 1, "first");
vInVec = vinfAt(rel, rr, i0, mu);
vOutVec = vinfAt(rel, rr, i1, mu);
vBefore = norm(V + vInVec);
vAfter = norm(V + vOutVec);
pc = struct(rp=rp, jdCA=jdCA, vinfIn=norm(vInVec), vinfOut=norm(vOutVec), ...
    turnDeg=acosd(dot(vInVec, vOutVec)/(norm(vInVec)*norm(vOutVec))), VPlanet=V, ...
    vSunBefore=vBefore, vSunAfter=vAfter, dvSun=vAfter - vBefore, vInVec=vInVec, vOutVec=vOutVec, ...
    soiKm=soi, sampleIn=i0, sampleOut=i1);
end

function w = vinfAt(rel, rr, i, mu)
%VINFAT Velocity relative to the planet far away: the speed with the planet's remaining pull taken off, along the velocity.
v = rel{i,["vx" "vy" "vz"]}.';
w = v/norm(v)*sqrt(norm(v)^2 - 2*mu/rr(i));
end
