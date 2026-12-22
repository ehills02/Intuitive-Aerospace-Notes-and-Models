function r = clipSurfaceRadius(latDeg, a, f)
%CLIPSURFACERADIUS Distance from Earth's centre to the ellipsoid surface at a latitude.
%
%   r = clipSurfaceRadius(latDeg, a, f)
%
%   latDeg   geocentric latitude (deg), -90 to 90; arrays allowed
%   a        equatorial radius (km), e.g. WGS84 6378.137
%   f        flattening, e.g. WGS84 1/298.257223563
%   r        distance from the centre to the surface along that latitude (km)
%
%   With b = a (1 - f), the ellipse x^2/a^2 + z^2/b^2 = 1 at angle lat from the equator has
%   r = a b / sqrt((b cos lat)^2 + (a sin lat)^2).
%
%   Example: r = clipSurfaceRadius(-2.2, 6378.137, 1/298.257223563);
arguments
    latDeg double {mustBeInRange(latDeg, -90, 90)}
    a (1,1) double {mustBePositive}
    f (1,1) double {mustBeInRange(f, 0, 1, "exclude-upper")}
end
b = a*(1 - f);
r = a*b./sqrt((b*cosd(latDeg)).^2 + (a*sind(latDeg)).^2);
end
