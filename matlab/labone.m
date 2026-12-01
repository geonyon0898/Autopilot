clear;clc;close all
%%
% This manuscript is to create a simulated fixed-wing aircraft.
% After completing this task, please consider the following questions.
% 1. Which frame is used to define the coordinates of the aircraft?
% 2. In which frame do we observe the aircraft?
%%
[V, F, colors] = aircraftMesh();
% Transform vertices from NED to XYZ (for matlab rendering)
R = [0, 1, 0;...
1, 0, 0;...
0, 0, -1];
V1 = V*R;
% Be familiar with the function patch
handle = patch('Vertices', V1, 'Faces', F,'FaceVertexCData',colors,'FaceColor','flat');
title('Spacecraft')
xlabel('East')
ylabel('North')
zlabel('-Down')
hold on
