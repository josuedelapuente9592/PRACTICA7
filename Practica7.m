% Parámetros 
Ra = 2;       
La = 0.023;  
Kt = 0.01;   
Ke = 0.01;   
J = 0.001;   
b = 0.0012;  
va = 1;      


%Espacios de estado
A = [-Ra/La, -Ke/La; 
      Kt/J,  -b/J];
B = [1/La; 0];

motor_system = @(t, x) A*x + B*va;


tspan_ia = [0 10]; % Tiempo de la corriente
[t1, x1] = ode45(motor_system, tspan_ia, [0; 0]);

figure(1)
plot(t1, x1(:,1), 'r', 'LineWidth', 1.5)
title('Ejercicio 1: Corriente de Armadura (i_a)')
xlabel('Tiempo (s)')
ylabel('Amperes (A)')
grid on


tspan_w = [0 10]; % Tiempo de la velocidad angular
[t2, x2] = ode45(motor_system, tspan_w, [0; 0]);

figure(2) 
plot(t2, x2(:,2), 'b', 'LineWidth', 1.5)
title('Ejercicio 1: Velocidad Angular (\omega_m)')
xlabel('Tiempo (s)')
ylabel('rad/s')
grid on