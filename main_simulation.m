clc
clear variables
close all
global V
global a

t_final = 40;
dt = 0.01;
t_total = 0:dt:t_final;

V  = 10;                    
kp = 4;                     
kd = 4;

Trajectory_Parameter

init_val = [0 0 0];      

N = length(t_total);
X_closed = zeros(N, 3);
X_closed(1, :) = init_val;

phase = 1;                  


e1_prev = init_val(1)-0;      
e2_prev = 0;
e3_prev = 0;
e4_prev = 0;

for i = 1:N-1

    x = init_val(1);
    y = init_val(2);

    
    if phase == 1 && y >= 40
        phase = 2;
    elseif phase == 2 && x >= 20
        phase = 3;
    elseif phase == 3 && x >= 80
        phase = 4;
    end

     if phase == 1
               e1      = x - 0;
e1_der  = (e1 - e1_prev) / dt;
  a  = (kp * e1) + (kd * e1_der);
        e1_prev = e1;

    elseif phase == 2
               dist2   = sqrt((x - 20)^2 + (y - 40)^2);
        e2      = R_T - dist2;
        e2_der  = (e2 - e2_prev) / dt;
        a       = -(V^2 / R_T) + (kp * e2) + (kd * e2_der);
        e2_prev = e2;

    elseif phase == 3
        e3      = 60 - y;
        e3_der  = (e3 - e3_prev) / dt;
        a       = (kp * e3) + (kd * e3_der);
        e3_prev = e3;
    else
              dist4   = sqrt((x - 80)^2 + (y - 90)^2);
        e4      = dist4 - R_L;
        e4_der  = (e4 - e4_prev) / dt;
        a       = (V^2 / R_L) + (kp * e4) + (kd * e4_der);
        e4_prev = e4;
    end
    [t, Y] = ode45(@Unicycle_ODE, [t_total(i) t_total(i+1)], init_val);
    init_val = Y(end, :);
    X_closed(i+1, :) = init_val;

end

figure;
plot(X_closed(:,1), X_closed(:,2), 'b', 'LineWidth', 2)
xlabel('X Position (m)')
ylabel('Y Position (m)')



