function drawAircraft(state)
%DRAWAIRCRAFT Render the simulated aircraft at its current NED pose.
% The Simulink vector starts with [pn pe pd u v w phi theta psi p q r].
% Position uses North-East-Down, and roll, pitch, and yaw are in radians.
% The coordinate model appends simulation time after the twelve states.

persistent aircraft
[V, faces, colors] = aircraftMesh();

phi = state(7);
theta = state(8);
psi = state(9);
roll = [
    1 0 0
    0 cos(phi) -sin(phi)
    0 sin(phi) cos(phi)
];
pitch = [
    cos(theta) 0 sin(theta)
    0 1 0
    -sin(theta) 0 cos(theta)
];
yaw = [
    cos(psi) -sin(psi) 0
    sin(psi) cos(psi) 0
    0 0 1
];

bodyToNed = yaw * pitch * roll;
nedVertices = V * bodyToNed.' + reshape(state(1:3), 1, 3);
plotVertices = [nedVertices(:, 2), nedVertices(:, 1), -nedVertices(:, 3)];

if isempty(aircraft) || ~isgraphics(aircraft, 'patch')
    window = figure('Name', 'Aircraft Attitude', 'NumberTitle', 'off');
    ax = axes('Parent', window);
    aircraft = patch(ax, 'Vertices', plotVertices, 'Faces', faces, ...
        'FaceVertexCData', colors, 'FaceColor', 'flat');
    title(ax, 'Aircraft');
    xlabel(ax, 'East');
    ylabel(ax, 'North');
    zlabel(ax, '-Down');
    grid(ax, 'on');
    axis(ax, 'equal');
    view(ax, 3);
else
    aircraft.Vertices = plotVertices;
end

drawnow limitrate
end
