function xdot = Unicycle_ODE(t, x)

global V
global a

xdot = [V*cos(x(3)); V*sin(x(3)); a/V];

end