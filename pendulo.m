function dxdt = pendulo(t, x, Ip, Mc, lp, Mp, Fc, Beq, g, Bp)

xc        = x(1);
xc_dot    = x(2);
alpha     = x(3);
alpha_dot = x(4);

fuerza = Fc;

den = (Mc + Mp)*Ip + Mc*Mp*lp^2 + (Mp^2)*(lp^2)*(sin(alpha))^2;

xc_ddot = ((Ip + Mp*lp^2)*fuerza + (Mp^2)*(lp^2)*g*cos(alpha)*sin(alpha) - (Ip + Mp*lp^2)*Beq*xc_dot - (Ip*Mp*lp - (Mp^2)*(lp^3))*(alpha_dot^2)*sin(alpha) - Mp*lp*alpha_dot*cos(alpha)*Bp) / den;

alpha_ddot = ((Mc + Mp)*Mp*g*lp*sin(alpha) - (Mc + Mp)*Bp*alpha_dot + fuerza*Mp*lp*cos(alpha) - (Mp^2)*(lp^2)*(alpha_dot^2)*sin(alpha)*cos(alpha) - Beq*Mp*lp*xc_dot*cos(alpha)) / den;

dxdt = zeros(4,1);
dxdt(1) = xc_dot;
dxdt(2) = xc_ddot;
dxdt(3) = alpha_dot;
dxdt(4) = alpha_ddot;

end