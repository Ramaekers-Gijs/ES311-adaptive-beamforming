function visualiseer_stralingsdiagram(h_WF, h_eind, b_0, B_aux, a, d, lambda, M, theta_I, methode_naam)
theta_as = linspace(-90, 90, 1801); % 1 meting per 0.1 graad 
w_tot = b_0 - B_aux * h_eind;
w_tot_WF = b_0 - B_aux * h_WF;

G_voor = zeros(size(theta_as));
G_na = zeros(size(theta_as));
G_na_WF = zeros(size(theta_as));

for idx = 1:length(theta_as)
    phi_hoek    = 2 * pi * d / lambda * sind(theta_as(idx));
    a_hoek      = a(phi_hoek, M);

    G_voor(idx) = abs(b_0' * a_hoek) / M;   % zonder filter
    G_na(idx)   = abs(w_tot' * a_hoek) / M; % met uiteindelijke gewichten
    G_na_WF(idx)   = abs(w_tot_WF' * a_hoek) / M; 
end

figure
plot(theta_as, 20*log10(G_voor + eps), 'k');
hold on
plot(theta_as, 20*log10(G_na + eps), 'b','LineWidth',2);
plot(theta_as, 20*log10(G_na_WF + eps), 'r--','LineWidth',1.5);
xline(theta_I, ':','Color','magenta','LineWidth',1.5);

xlabel('\theta (^\circ)');
ylabel('|G(\theta)| / M (dB)');
title('Vergelijking Stralingsdiagrammen');
legend('Zonder filter (hoofdbundel)', ['Met ' methode_naam '-filter'], 'theoretische Wiener-filter', ['Stoorzender (\theta_I = ' num2str(theta_I) '^\circ)'], 'Location', 'southwest');
ylim([-80 5]); xlim([-90 90]); grid on;
end