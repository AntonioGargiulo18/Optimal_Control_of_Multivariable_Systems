
%% Compensatore
%{
out=sim("ARetroazione"); 

figure
plot(out.yc.time,out.yc.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (Compensatore)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out.uc.time,out.uc.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (Compensatore)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%% Integratore
out=sim("ARetroazione"); 
figure
plot(out.yi.time,out.yi.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (Integratore)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out.ui.time,out.ui.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (Integratore)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%% LQ control
out=sim("ARetroazione"); 
figure
plot(out.ylq.time,out.ylq.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (LQR)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out.ulq.time,out.ulq.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (LQR)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%}
%% Simulazioni con Osservatori


%% Integratore + Osservatore

out2=sim("BRetroazioneOsservatore"); 
%{
figure
plot(out2.yio.time,out2.yio.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (Integratore+Osservatore)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out2.uio.time,out2.uio.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (Integratore+Osservatore)');
xlabel('tempo [s]'), ylabel('coppia [N]');
%}
%% LQ control 
%{
figure
plot(out2.ylqo.time,out2.ylqo.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (LQR+Osservatore)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out2.ulqo.time,out2.ulqo.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (LQR+Osservatore)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%% Errore osservatore integratore
figure
plot(out2.ei.time,out2.ei.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('x-x^');
title('Errore x^-x (Osservatore per LQR)');
xlabel('tempo [s]'), ylabel('[°]');
%}

%% LQ + Osservatore + Rumore
out2=sim("BRetroazioneOsservatore"); 
figure
plot(out2.ylqn.time,out2.ylqn.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (LQ+Osservatore+Rumore)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out2.ulqn.time,out2.ulqn.signals.values,'LineWidth',2);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (LQ+Osservatore+Rumore)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%% LQ+Kalmann  
figure
plot(out2.yk.time,out2.yk.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('ThetaX','ThetaY','BetaX','BetaY');
title('Posizioni angolari (LQR+Kalmann)');
xlabel('tempo [s]'), ylabel('angolo [°]');

figure
plot(out2.uk.time,out2.uk.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('Tx','Ty');
title('Ingressi di controllo (LQR+Kalmann)');
xlabel('tempo [s]'), ylabel('coppia [N]');

%% Errore Kalmann LQ
figure
plot(out2.ek.time,out2.ek.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('x-x^');
title('Errore x-x^ (LQR+Kalmann+Rumore)');
xlabel('tempo [s]'), ylabel('[]');
%% Errore Osservatore+ LQ
figure
plot(out2.exn.time,out2.exn.signals.values,'LineWidth',1);         %% CS plot
grid;
legend('x-x^');
title('Errore x-x^ (LQ+Osservatore+rumore)');
xlabel('tempo [s]'), ylabel('[]');
%}



