function [along, across] = clipPlatePush(theta, rhoS, rhoD, bus, wingArea)
%CLIPPLATEPUSH Sunlight push on the craft when both solar wings are turned off the Sun.
%
%   [along, across] = clipPlatePush(theta, rhoS, rhoD, bus, wingArea)
%
%   theta       angle between the wing normal and the Sun line (deg), 0 to 90
%   rhoS, rhoD  share of light the wing cells reflect like a mirror and scatter (0 to 1, together at most 1); arrays of one size are allowed
%   bus         push from the bus face, as area times its push factor (m^2); it keeps facing the Sun
%   wingArea    area of one wing (m^2); there are two
%   along       push along the Sun line, as an equivalent area (m^2): push = sunlight pressure x along
%   across      push perpendicular to the Sun line, same units
%
%   One lit flat plate of area A turned theta from the Sun feels, with c = cos(theta),
%   F = P A c [ (1 - rhoS) u - 2 (rhoS c + rhoD/3) n ], u the direction the light travels and n the
%   plate's normal. Two wings give twice that; their sideways parts add because they turn together.
%
%   Example: [a, p] = clipPlatePush(72, 0.04, 0.04, 40, 58.22);
arguments
    theta (1,:) double {mustBeGreaterThanOrEqual(theta, 0), mustBeLessThanOrEqual(theta, 90)}
    rhoS double {mustBeInRange(rhoS, 0, 1)}
    rhoD double {mustBeInRange(rhoD, 0, 1)}
    bus double
    wingArea (1,1) double {mustBePositive}
end
c = cosd(theta);
s = sind(theta);
along = 2*wingArea*(c*(1 - rhoS) + 2*c.^3*rhoS + 2/3*c.^2*rhoD) + bus;
across = 2*wingArea*2*c.*s.*(c*rhoS + rhoD/3);
end
