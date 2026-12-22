function m = clipModel(center, cr, opt)
%CLIPMODEL Force model for Europa Clipper as Aerospace Toolbox propagator options.
%
%   m = clipModel("Sun", 1.0938) builds the options and physical properties
%   that propagateOrbit needs. m.o goes to NumericalPropagatorOptions, m.pp to
%   PhysicalProperties.
%
%   center   "Sun", "Mars" or "Earth": the body the state is measured from
%   cr       reflectivity coefficient (the "push factor"), dimensionless
%   opt.Degree          gravity-field degree for Mars (GMM-2B) or Earth (EGM2008), default 20
%   opt.ThirdHarmonics  "Mars" or "Earth" to give that body's field (not a point mass) while the Sun is the centre
%   opt.Without         forces to leave out: third-body names ("Jupiter", "Sun" for a planet centre, ...) and/or "SRP"
%                       for sunlight. Any other name, the centre included, errors with clipModel:unknownForce.
%
%   Forces: the central body (a point mass for the Sun, its field for Mars or
%   Earth); every other planet and the Moon as point masses (plus the Sun when
%   the centre is a planet); sunlight pressure on a flat 135.24 m^2, 5,991 kg
%   craft (cannonball). Ephemeris: the toolbox's DE430. ODE113, RelTol 1e-12.
%
%   Example: m = clipModel("Earth", 1.0938);
%            m = clipModel("Sun", 1.0938, Without="Jupiter");   % the same model without Jupiter's pull
arguments
    center (1,1) string
    cr (1,1) double
    opt.Degree (1,1) double = 20
    opt.ThirdHarmonics (1,:) string = strings(1,0)
    opt.Without (1,:) string = strings(1,0)
end
mass = 5991;                               % kg, dry 3241 + propellant 2750 (Horizons -159 page)
area = 2*14.2*4.1 + 4.7*4.0;               % m^2: both wings' outline plus a bus face (ours)
pressure = 1367.6/299792458;               % N/m^2 at 1 AU: solar constant (Horizons Sun page) / c
bodies = ["Mercury" "Venus" "Earth" "Moon" "Mars" "Jupiter" "Saturn" "Uranus" "Neptune"];
third = bodies(bodies ~= center);
if center ~= "Sun"
    third = ["Sun" third];
end
bad = setdiff(opt.Without, [third "SRP"]);
if ~isempty(bad)
    error("clipModel:unknownForce", "Cannot leave out %s: not a force of the %s-centred model.", strjoin(bad, ", "), center)
end
third = third(~ismember(third, opt.Without));
ws = warning("off", "all");                % the toolbox warns when it adjusts the field model
cleanup = onCleanup(@() warning(ws));
o = Aero.spacecraft.NumericalPropagatorOptions;
o.CentralBodyOptions = Aero.spacecraft.CentralBodyOptions(CentralBody=center);
switch center
    case "Sun"
        o.GravitationalPotentialModel = "point-mass";
    case "Mars"
        o.GravitationalPotentialModel = "spherical-harmonics";
        o.SphericalHarmonicModel = "GMM2B";
        o.SphericalHarmonicDegree = opt.Degree;
    case "Earth"
        o.GravitationalPotentialModel = "spherical-harmonics";
        o.SphericalHarmonicModel = "EGM2008";
        o.SphericalHarmonicDegree = opt.Degree;
        o.IncludeEarthEclipse = true;
end
o.ThirdBodyOptions.IncludeThirdBodyGravity = true;
o.ThirdBodyOptions.ThirdBodyGravitySource = third;
for h = opt.ThirdHarmonics
    o.ThirdBodyOptions.(char(h)).GravitationalPotentialModel = "spherical-harmonics";
    if h == "Mars"
        o.ThirdBodyOptions.Mars.SphericalHarmonicModel = "GMM2B";
        o.ThirdBodyOptions.Mars.SphericalHarmonicDegree = opt.Degree;
    else
        o.ThirdBodyOptions.Earth.SphericalHarmonicModel = "EGM2008";
        o.ThirdBodyOptions.Earth.SphericalHarmonicDegree = opt.Degree;
    end
end
o.PlanetaryEphemerisModel = "de430";
o.IncludeSRP = ~ismember("SRP", opt.Without);
o.SolarFluxPressure = pressure;
o.ODESolver = "ode113";
o.ODESet = odeset(RelTol=1e-12, AbsTol=1e-3);   % AbsTol in metres and m/s
pp = Aero.spacecraft.PhysicalProperties(Mass=mass, SRPArea=area, ReflectivityCoefficient=cr);
m = struct(o=o, pp=pp, center=center, cr=cr);
end
