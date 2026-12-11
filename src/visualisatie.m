function visualisatie(M, freq, x)    
    figure('Color', 'w', 'Position', [100, 100, 1100, 450]);
    tiledlayout(1, M, 'TileSpacing', 'compact', 'Padding', 'compact');

    y = linspace(0,1/freq*5,1000);
    
    for m = 1:M
        nexttile;
    
        % Teken de rode golf op zijn eigen as
        plot(real(x(m,y)), y, 'r', 'LineWidth', 1.8);
    
        xlim([-1.2, 1.2]);
        ylim([y(1), y(end)]);
        grid on;
        box on;
        title(sprintf('%d', m), 'FontSize', 8);
        xlabel('Re{}');
    
        if m == 1
            ylabel('Tijd');
        else
            yticklabels([]);
        end
    end
    
    sgtitle(sprintf('Ontvangen signalen op %d antennes',M), 'FontSize', 10, 'FontWeight', 'bold');
end