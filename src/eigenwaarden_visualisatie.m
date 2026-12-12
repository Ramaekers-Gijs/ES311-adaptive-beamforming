function eigenwaarden_visualisatie(R, A_T_cte, A_I_cte, sigma2_cte)
    dB = -20:2:40;
    N=length(dB);

    Amplitude_var = 10.^(dB/20);
    Power_var = 10.^(dB/10);

    var_T = zeros(3,N);
    var_I = zeros(3,N);
    var_Ruis = zeros(3,N);

    for i = 1:N
        eigen_val = sort( real(eig(R(Amplitude_var(i),A_I_cte,sigma2_cte))), 'descend');
        var_T(:,i) = eigen_val(1:3);

        eigen_val = sort( real(eig(R(A_T_cte,Amplitude_var(i),sigma2_cte))), 'descend');
        var_I(:,i) = eigen_val(1:3);

        eigen_val = sort( real(eig(R(A_T_cte,A_I_cte,Power_var(i)))), 'descend');
        var_Ruis(:,i) = eigen_val(1:3);
    end
    figure('Color', 'w', 'Position', [100 100 1050 350]);

    subplot(1,3,1); plot_lijnen(dB, var_T, 'Variatie van A_T', 'A_T (dB)');
    subplot(1,3,2); plot_lijnen(dB, var_I, 'Variatie van A_I', 'A_I (dB)');
    subplot(1,3,3); plot_lijnen(dB, var_Ruis, 'Variatie van de ruis', '\sigma_v^2 (dB)');
end

function plot_lijnen(x, y, titel, xlab)
    semilogy(x, y(1,:), '-o', x, y(2,:), '-s', x, y(3,:), '-^', 'MarkerSize', 4);
    grid on; 
    xlim([-20 40]);
    title(titel); 
    xlabel(xlab); 
    ylabel('\lambda');
end