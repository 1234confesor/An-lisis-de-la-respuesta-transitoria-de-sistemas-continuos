%% A4_Analisis_Discreto.m
% Análisis completo del sistema en tiempo discreto (Capítulo 4)

clear; clc; close all;

%% ====== Cargar el modelo continuo y discreto (de A2 y A3) ======
load('A2_model.mat');   % Carga A, B, Cmat, D, sys, sysd, p

disp('====================================');
disp(' MATRICES DEL SISTEMA DISCRETO ');
disp('====================================');

G = sysd.A;
H = sysd.B;

disp('G ='); disp(G);
disp('H ='); disp(H);

%% ====== Polos en tiempo discreto ======
z_polos = eig(G);

disp('Polos del sistema discreto (en el plano-z):');
disp(z_polos);

%% ====== Graficar los polos en el plano-z ======
figure(1);
plot(real(z_polos), imag(z_polos), 'x', 'MarkerSize', 12, 'LineWidth', 2);
hold on;

% Círculo unidad
th = linspace(0, 2*pi, 300);
plot(cos(th), sin(th), '--');
hold off;

title('Polos del sistema en el plano-z');
xlabel('Parte real');
ylabel('Parte imaginaria');
axis equal;
grid on;
saveas(gcf,'A4_polos_plano_z.png');

%% ====== Respuesta al escalón en tiempo discreto ======
figure(2);
step(sysd);
title('Respuesta al escalón (sistema discreto)');
grid on;
saveas(gcf,'A4_step_discreto.png');

%% ====== Respuesta al impulso en tiempo discreto ======
figure(3);
impulse(sysd);
title('Respuesta al impulso (sistema discreto)');
grid on;
saveas(gcf,'A4_impulse_discreto.png');

%% ====== Respuesta a rampa en tiempo discreto ======
N = 300;               % número de muestras
t_d = (0:N-1)*sysd.Ts; % vector de tiempo discreto
u_rampa = t_d;         % rampa unitaria

figure(4);
lsim(sysd, u_rampa, t_d);
title('Respuesta a la rampa (sistema discreto)');
grid on;
saveas(gcf,'A4_rampa_discreto.png');

%% ====== Comparación opcional: continuo vs discreto ======
figure(5);
step(sys, 'b', sysd, 'r--');
title('Comparación: paso continuo (azul) vs discreto (rojo)');
legend('Continuo', 'Discreto');
grid on;
saveas(gcf,'A4_comparacion_step.png');

%% ====== Mensaje final ======
disp('----------------------------------');
disp(' A4 COMPLETADO: ');
disp(' - Polos en z');
disp(' - Plano-z');
disp(' - Respuestas: paso, impulso, rampa');
disp(' - Comparación continuo vs discreto');
disp('----------------------------------');
