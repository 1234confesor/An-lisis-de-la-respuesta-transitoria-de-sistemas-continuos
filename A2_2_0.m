% A2_Reporte_circuito.m
% Derivación verificada: matrices A,B,C,D y simulaciones
clear; close all; clc;

% ----- Parámetros -----
R1 = 10;        % ohm
R2 = 20;        % ohm
L  = 0.5;       % H

% Cambia C según prefieras:
C = 100e-6;     % opción A (100 μF)
% C = 0.02;     % opción B (0.02 F)

% ----- Matrices (2 estados: x1 = i1, x2 = vC) -----
A = [ -R1*R2/(L*(R1+R2)),   -R1/(L*(R1+R2));
      R1/(C*(R1+R2)),      -1/(C*(R1+R2)) ];

B = [1/L; 0];
Cmat = [0 1];
D = 0;

% Mostrar matrices
disp('A ='); disp(A);
disp('B ='); disp(B);
disp('C ='); disp(Cmat);

% ----- Sistema continuo -----
sys = ss(A, B, Cmat, D);

% ----- Polos (autovalores) -----
p = eig(A);
disp('Polos del sistema (partes reales):');
disp(p);

% ----- Tiempo -----
t = 0:1e-4:0.1;  % ajusta si usas C=0.02 (podrías ampliar t y reducir resolución)

% ----- 1) Respuesta al escalón -----
figure(1);
step(sys, t);
title('Respuesta al escalón (v_C)');
grid on;
saveas(gcf,'A2_step_vC.png');

% ----- 2) Respuesta al impulso -----
figure(2);
impulse(sys, t);
title('Respuesta al impulso (v_C)');
grid on;
saveas(gcf,'A2_impulse_vC.png');

% ----- 3) Respuesta a rampa -----
u = t; % rampa unitaria
figure(3);
lsim(sys, u, t);
title('Respuesta a la rampa (v_C)');
grid on;
saveas(gcf,'A2_ramp_vC.png');

% ----- 4) Convertir a discreto (ejemplo) -----
% Elegir Ts: si C es pequeño (100e-6) la dinámica es rápida -> Ts pequeño
% si C=0.02 la dinámica es lenta -> Ts puede ser mayor
Ts = 1e-4;
sysd = c2d(sys, Ts, 'zoh');
disp('A discreta:'); disp(sysd.A);
disp('B discreta:'); disp(sysd.B);

% Guardar variables útiles para el reporte
save('A2_model.mat','A','B','Cmat','D','sys','sysd','p');
% A2_Reporte_circuito.m
% Derivación verificada: matrices A,B,C,D y simulaciones
clear; close all; clc;

% ----- Parámetros -----
R1 = 10;        % ohm
R2 = 20;        % ohm
L  = 0.5;       % H

% Cambia C según prefieras:
C = 100e-6;     % opción A (100 μF)
% C = 0.02;     % opción B (0.02 F)

% ----- Matrices (2 estados: x1 = i1, x2 = vC) -----
A = [ -R1*R2/(L*(R1+R2)),   -R1/(L*(R1+R2));
      R1/(C*(R1+R2)),      -1/(C*(R1+R2)) ];

B = [1/L; 0];
Cmat = [0 1];
D = 0;

% Mostrar matrices
disp('A ='); disp(A);
disp('B ='); disp(B);
disp('C ='); disp(Cmat);

% ----- Sistema continuo -----
sys = ss(A, B, Cmat, D);

% ----- Polos (autovalores) -----
p = eig(A);
disp('Polos del sistema (partes reales):');
disp(p);

% ----- Tiempo -----
t = 0:1e-4:0.1;  % ajusta si usas C=0.02 (podrías ampliar t y reducir resolución)

% ----- 1) Respuesta al escalón -----
figure(1);
step(sys, t);
title('Respuesta al escalón (v_C)');
grid on;
saveas(gcf,'A2_step_vC.png');

% ----- 2) Respuesta al impulso -----
figure(2);
impulse(sys, t);
title('Respuesta al impulso (v_C)');
grid on;
saveas(gcf,'A2_impulse_vC.png');

% ----- 3) Respuesta a rampa -----
u = t; % rampa unitaria
figure(3);
lsim(sys, u, t);
title('Respuesta a la rampa (v_C)');
grid on;
saveas(gcf,'A2_ramp_vC.png');

% ----- 4) Convertir a discreto (ejemplo) -----
% Elegir Ts: si C es pequeño (100e-6) la dinámica es rápida -> Ts pequeño
% si C=0.02 la dinámica es lenta -> Ts puede ser mayor
Ts = 1e-4;
sysd = c2d(sys, Ts, 'zoh');
disp('A discreta:'); disp(sysd.A);
disp('B discreta:'); disp(sysd.B);

% Guardar variables útiles para el reporte
save('A2_model.mat','A','B','Cmat','D','sys','sysd','p');
