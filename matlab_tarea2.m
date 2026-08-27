Ip  = 0.0079;
Mc  = 0.7031;
lp  = 0.3302;
Mp  = 0.23;
Fc  = 0;
Beq = 4.3;
g   = 9.81;
Bp  = 0.0024;

x0 = 0;
v0 = 0;
alpha0 = 0.1;
alpha_dot0 = 0;

x_inicial = [x0; v0; alpha0; alpha_dot0];

t_inicio = 0;
t_final  = 10;
tspan    = [t_inicio t_final];

[t, x] = ode45(@(t,x) pendulo(t, x, Ip, Mc, lp, Mp, Fc, Beq, g, Bp), tspan, x_inicial);
plot(t, x(:,1), t, x(:,3));