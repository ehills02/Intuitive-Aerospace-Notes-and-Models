function L = clipArcLength(t, P, t1, t2)
%CLIPARCLENGTH Length of the path through sampled positions between two times.
%
%   L = clipArcLength(t, P, t1, t2)
%
%   t        1xN sample times, strictly increasing (any unit)
%   P        3xN positions at those times (km)
%   t1, t2   start and end of the stretch, t(1) <= t1 <= t2 <= t(end)
%   L        path length (km): a cubic spline through the samples, its speed integrated over [t1, t2]
%
%   Errors with clip:outsideSamples if [t1, t2] is not inside the samples.
%
%   Example: L = clipArcLength(0:10, [cos(0:10); sin(0:10); zeros(1,11)], 0, 2*pi);
arguments
    t (1,:) double
    P (3,:) double
    t1 (1,1) double
    t2 (1,1) double
end
if t1 < t(1) || t2 > t(end) || t2 < t1
    error("clip:outsideSamples", "The stretch [%g, %g] is not inside the samples [%g, %g].", t1, t2, t(1), t(end))
end
if t2 == t1
    L = 0;
    return
end
pp = spline(t, P);                                   % not-a-knot cubic through each coordinate
dpp = ppDerivative(pp);
speed = @(s) vecnorm(ppval(dpp, s), 2, 1);
L = integral(speed, t1, t2, RelTol=1e-12, AbsTol=0);
end

function d = ppDerivative(pp)
% Derivative of a piecewise polynomial in ppval form (coefficients highest power first)
[brk, coefs, ~, k, dim] = unmkpp(pp);
d = mkpp(brk, coefs(:, 1:k-1).*(k-1:-1:1), dim);
end
