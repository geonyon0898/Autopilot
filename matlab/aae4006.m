clear; clc;

obs = [-1.5 3.2; 1.8 3.3; -3.7 1.5; -1.5 1.3; 0.8 1.2; 3.3 1.5;
       -4.0 -1.0; -2.3 -0.7; 0.0 -0.5; 2.0 -1.5; 3.7 -0.8;
       -3.5 -2.9; -0.9 -3.9; 2.0 -3.5; 3.5 -2.25];

S = [-1.5 -0.6];
E = [1.8 2.3];

step = 0.03;
safe = 0.5;
stop = 0.10;
ang = [0 10 -10 20 -20 30 -30 45 -45 60 -60 90 -90]*pi/180;

P = S;
path = P;

while norm(E-P) > stop
    a0 = atan2(E(2)-P(2), E(1)-P(1));
    moved = 0;

    for a = ang
        Q = P + step*[cos(a0+a) sin(a0+a)];
        if min(segDist(obs,P,Q)) > safe && norm(E-Q) < norm(E-P)
            P = Q;
            path = [path; P];
            moved = 1;
            break;
        end
    end

    if moved == 0
        break;
    end
end

path = [path; E];

d = zeros(size(path,1),1);
for i = 1:size(path,1)
    d(i) = min(vecnorm(obs - path(i,:),2,2));
end

fprintf('Minimum distance = %.4f\n', min(d));
fprintf('Maximum distance = %.4f\n', max(d));
fprintf('Path length = %.4f\n', sum(vecnorm(diff(path),2,2)));

plot(obs(:,1),obs(:,2),'rx',path(:,1),path(:,2),'b-',S(1),S(2),'go',E(1),E(2),'bo');
axis equal; grid on;

function d = segDist(P,A,B)
AB = B-A;
t = sum((P-A).*AB,2) / sum(AB.^2);
t = max(0,min(1,t));
C = A + t.*AB;
d = vecnorm(P-C,2,2);
end