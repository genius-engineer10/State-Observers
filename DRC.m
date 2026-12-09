s = tf('s')
% P matrix
wn1 = 5;
zeta1 = 0.3;
p = wn1^2/(s^2 + 2*wn1*zeta1*s + wn1^2)

% pn matrix
wn2 = 7;
zeta2 = 0.2;
pn = wn2^2/(s^2 + 2*wn2*zeta2*s + wn2^2)

% Q matrix 
q = 40000/(s^2 + 360*s + 40000)

% pn^-1
pn_inv = inv(pn) 

% coeff of p
n1 = p.Numerator{1}
d1 = p.Denominator{1}
% Coefficients of pn and q
n2 = pn.Numerator{1};
d2 = pn.Denominator{1};
nq = q.Numerator{1};
dq = q.Denominator{1};
% q* Pn_inv
T = minreal(q*pn_inv)
nT  = T.Numerator{1}
dT = T.Denominator{1}

kp =5;
ki = 4;
kd = 0.5;