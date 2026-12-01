function [V, F, colors] = aircraftMesh()
% AIRCRAFTMESH Vertices, faces, and flat colors from the Lab 1 model.
% Body axes are forward, right, and down. The origin is the center of mass.

fuse_l1 = 1.5; % Center of mass to the tip
fuse_l2 = 1;   % Center of mass to the widest section
fuse_l3 = 5;   % Center of mass to the tail
fuse_h = 1;
fuse_w = 1;
wing_l = 2;
wing_w = 6;
tail_h = 1;
tailwing_l = 1;
tailwing_w = 3;

V = [
    fuse_l1, 0, 0
    fuse_l2, fuse_w/2, fuse_h/2
    fuse_l2, -fuse_w/2, fuse_h/2
    fuse_l2, -fuse_w/2, -fuse_h/2
    fuse_l2, fuse_w/2, -fuse_h/2
    -fuse_l3, 0, 0
    0, wing_w/2, 0
    -wing_l, wing_w/2, 0
    -wing_l, -wing_w/2, 0
    0, -wing_w/2, 0
    -fuse_l3+tailwing_l, tailwing_w/2, 0
    -fuse_l3, tailwing_w/2, 0
    -fuse_l3, -tailwing_w/2, 0
    -fuse_l3+tailwing_l, -tailwing_w/2, 0
    -fuse_l3+tailwing_l, 0, 0
    -fuse_l3, 0, -tail_h
];
F = [
    1 2 3 1
    1 3 4 1
    1 4 5 1
    1 2 5 1
    2 3 6 2
    3 4 6 3
    4 5 6 4
    2 5 6 2
    7 8 9 10
    11 12 13 14
    6 15 16 6
];
green = [0, 1, 0];
cyan = [0, 1, 1];
blue = [0, 0, 1];
red = [1, 0, 0];
yellow = [1, 1, 0];
colors = [
    green
    cyan
    blue
    cyan
    green
    cyan
    blue
    cyan
    red
    red
    yellow
];
end
