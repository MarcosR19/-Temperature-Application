% Temperature application
% Constants
Tb = 170;   
T0 = 70;
ta = 10; 

% Use ode 45 to solve for temperatures at 10, 20, 40 s
[t,T] = ode45(@(t,T) (Tb - T)/ta, [0 10], T0);
fprintf("The temperature after 10 seconds is %.2fF\n", T(end));
[t,T] = ode45(@(t,T) (Tb - T)/ta, [0 20], T0);
fprintf("The temperature after 20 seconds is %.2fF\n", T(end));
[t,T] = ode45(@(t,T) (Tb - T)/ta, [0 40], T0);
fprintf("The temperature after 40 seconds is %.2fF\n", T(end));

% Logical comparison to find when temperature nears 160F
[~,idx] = min(abs(T - 160));
time160 = t(idx);
fprintf("It will take %.1f seconds for the object to reach 160°F\n", time160);

% Plot data
figure
plot(t, T)
grid on
title('Temperature of Object in Bath')
xlabel('Time(s)')
ylabel('Temperature (F)')
ylim([0 180])
xlim([0 40])