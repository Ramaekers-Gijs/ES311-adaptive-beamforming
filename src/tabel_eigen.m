function T = tabel_eigen(R, R_hat)
M = size(R, 1); % Aantal antennes (bijv. 7)

[~, val_th] = eig(R);
val_th = sort(real(diag(val_th)), 'descend');

[~, val_sch] = eig(R_hat);
val_sch = sort(real(diag(val_sch)), 'descend');

data = [val_th.'; val_sch.'];
kolom_namen = compose('lambda_%d', 1:M);
rij_namen = {'R_theorie', 'R_geschat'};

T = array2table(round(data, 4), 'VariableNames', kolom_namen, 'RowNames', rij_namen);
disp(T);
end