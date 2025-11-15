% ================================
% A3 - Discretización del sistema
% ================================
clear; close all; clc;

% ----- Parámetros -----
R1 = 10;        
R2 = 20;       
L  = 0.5;

% Cambia C según prefieras:
C = 100e-6;         % opción A (100 μF)
% C = 0.02;         % opción B (0.02 F)

% ----- Matrices en continuo -----
A = [ -R1*R2/(L*(R1+R2)),   -R1/(L*(R1+R2));
       R1/(C*(R1+R2)),      -1/(C*(R1+R2)) ];

B = [1/L; 0];
Cmat = [0 1];
D = 0;

sys = ss(A, B, Cmat, D);

disp('A continua ='); disp(A);
disp('B continua ='); disp(B);

% ============================
%           A3 DISCRETO
% ============================

% ---- Selección de Ts ----
% Cuando C es muy pequeño, la respuesta es rápida ⇒ Ts pequeño
% Cuando C = 0.02 F ⇒ respuesta más lenta ⇒ Ts más grande
Ts = 1e-4;  
% Si usas C=0.02, puedes usar Ts = 1e-3 sin problema

% ---- Discretización ----
sysd = c2d(sys, Ts, 'zoh');

Ad = sysd.A;
Bd = sysd.B;

disp('A discreta (Ad) ='); disp(Ad);
disp('B discreta (Bd) ='); disp(Bd);
disp('Polos discretos ='); disp(eig(Ad));

% ============================
%      COMPARACIÓN ESCALÓN
% ============================

t = 0:Ts:0.05;   % tiempo discreto y continuo igualado

figure(1);
step(sys, t); hold on;
step(sysd, t, '--');
grid on;
title(['Comparación de respuestas (continuo vs discreto), Ts = ' num2str(Ts)]);
legend('Continuo','Discreto');
saveas(gcf,'A3_step_compare.png');

% ----- Guardar variables -----
save('A3_modelo_discreto.mat','A','B','Ad','Bd','sys','sysd','Ts');
