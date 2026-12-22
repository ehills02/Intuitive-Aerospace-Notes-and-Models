function c = vizColors()
%VIZCOLORS The companion's figure colours, as the video uses them.
%
%   c = vizColors() returns a struct of hex colours:
%   c.jpl   #0096CC  JPL's path and numbers
%   c.mine  #E5780D  my runs (2.99:1 on white, so every orange mark carries a visible label)
%   c.ref   #7F7F7F  references: orbits, a median, a planet
%   c.ink   #191919  text
%   c.ink2  #666666  secondary text, axes
%   c.grid  #E7E7E7  hairline grid
%   c.earth #CFE3F1  Earth's disc
%   c.sun   #E5A500  the Sun's dot
%   The two series colours pass the dataviz palette check (lightness, chroma, colour-blind separation).
%
%   Example: c = vizColors(); plot(1:3, Color=c.mine)
c = struct(jpl="#0096CC", mine="#E5780D", ref="#7F7F7F", ink="#191919", ink2="#666666", grid="#E7E7E7", ...
    earth="#CFE3F1", sun="#E5A500");
end
