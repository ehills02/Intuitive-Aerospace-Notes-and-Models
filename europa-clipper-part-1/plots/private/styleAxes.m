function styleAxes(ax, gridOn)
%STYLEAXES Recessive axes for the companion's figures: secondary-ink axes, hairline grid, no box.
%
%   styleAxes(ax)          grid on both axes
%   styleAxes(ax, false)   no grid
%
%   Example: styleAxes(gca)
arguments
    ax (1,1) matlab.graphics.axis.Axes
    gridOn (1,1) logical = true
end
c = vizColors();
ax.Box = "off";
ax.XColor = c.ink2;
ax.YColor = c.ink2;
ax.GridColor = c.grid;
ax.GridAlpha = 1;
ax.MinorGridColor = c.grid;
ax.TitleFontWeight = "normal";
ax.Title.Color = c.ink;
ax.XGrid = gridOn;
ax.YGrid = gridOn;
ax.Layer = "bottom";
end
