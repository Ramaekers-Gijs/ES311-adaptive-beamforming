function visualiseer_MSE2(MSE_evolutie, Error_inst, aantal_stappen,J_min_th,J_min_LMS, methode_naam)
% MSE per stap (MSE = E[|e|^2])
snapshots = 1:aantal_stappen;

figure
hold on
plot(snapshots, 10*log10(MSE_evolutie), 'b','LineWidth',1);
yline(10*log10(J_min_th),'--')
yline(10*log10(J_min_LMS),'r--','LineWidth',1)
plot(snapshots,10*log10(Error_inst),'Color',[0.7 0.7 0.7])
legend('MSE (Monte Carlo)', 'J_{min, WF} (theoretisch)', 'J_{\infty, LMS} (theoretisch)','|e(n)²|, 1 realisatie', 'Location', 'best');

xlabel('Iteratie n');
ylabel('MSE (dB)');
title(['Evolutie van de MSE met ' methode_naam '-filter']);
grid on;
box on;
xlim([1, aantal_stappen]);
ylim([floor(min(10*log10(Error_inst))) - 1.5, ceil(max(10*log10(MSE_evolutie))) + 1]);
end