function xy = orbitOutline(q, Q)
%ORBITOUTLINE Points around an orbit with nearest distance q and farthest Q from the Sun at a focus, Nx2.
%   The far point is on the right of the x-axis. Units as given.
a = (q + Q)/2;
e = (Q - q)/(Q + q);
nu = linspace(0, 2*pi, 401).';               % true anomaly
r = a*(1 - e^2)./(1 + e*cos(nu));            % distance from the focus
xy = [-r.*cos(nu) -r.*sin(nu)];              % turned half a revolution so the far point is on the right
end
