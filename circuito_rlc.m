% Parámetros del circuito
R1 = 10;      % ohm
R2 = 20;      % ohm
L  = 0.5;     % H
C  = 100e-6;  % F

% Matriz A
A = [
 -R1*R2/(L*(R1+R2)),   -R1/(L*(R1+R2));
  R1/(C*(R1+R2)),      -1/(C*(R1+R2))
];

% Matriz B
B = [1/L; 0];

% Salida = voltaje del capacitor
Cmat = [0 1];
D = 0;

% Crear sistema continuo
sys = ss(A,B,Cmat,D);

t = 0:1e-4:0.1;

% Respuesta al escalón
figure; step(sys,t);
title("Respuesta al escalón");

% Respuesta al impulso
figure; impulse(sys,t);
title("Respuesta al impulso");

% Respuesta a la rampa
u = t;
figure; lsim(sys,u,t);
title("Respuesta a la rampa");
