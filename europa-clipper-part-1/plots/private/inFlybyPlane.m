function p = inFlybyPlane(X, ca)
%INFLYBYPLANE Positions from a planet's centre (3xN or 6xN, km) in the plane of a pass, Nx2 thousand km:
%   x toward the closest approach ca.r, y along the motion there (ca.v).
ex = ca.r/norm(ca.r);
hn = cross(ca.r, ca.v);
ey = cross(hn/norm(hn), ex);
p = X(1:3, :).'*[ex ey]/1000;
end
