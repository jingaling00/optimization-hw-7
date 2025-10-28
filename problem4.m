A = zeros(567, 729);
b = ones(567,1);
lb = zeros(729,1);
ub = ones(729,1);

% Building A
% First family: each cell has 1 number
row_ind = 0;
for i=1:3
    for j=1:3
        for k=1:3
            for l=1:3
                row_ind = row_ind + 1;
                for m=1:9
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Second family: every small tic-tac-toe grid has 1 of each integer
for i=1:3
    for j=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for k=1:3
                for l=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Third family: every column has 1 of each integer
for i=1:3
    for k=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for j=1:3
                for l=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Fourth family: each row has 1 of each integer
for j=1:3
    for l=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for i=1:3
                for k=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Fifth family
for i=1:3
    for l=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for j=1:3
                for k=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end


% Sixth family
for j=1:3
    for k=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for i=1:3
                for l=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Seventh family
for k=1:3
    for l=1:3
        for m=1:9
            row_ind = row_ind + 1;
            for i=1:3
                for j=1:3
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end


M = [1 2 3 6 4 5 0 0 0;
    4 5 6 0 0 0 0 0 0;
    7 8 9 0 0 0 0 0 0;
    5 0 0 0 0 0 0 0 0;
    8 0 0 0 0 0 0 0 0;
    2 0 0 0 0 0 0 0 0;
    0 0 0 0 0 0 0 0 0;
    0 0 0 0 0 0 0 0 0;
    0 0 0 0 0 0 0 0 0];
    

% Building cost function
n = zeros(729,1);

% Vector with entries of 1 where entries of M are nonzero
for i=1:3
    for j=1:3
        for k=1:3
            for l=1:3
                p = 3*(i-1) + k;
                q = 3*(j-1) + l;
                m = M(p,q);
                if m ~= 0
                    col_ind = col_map(i,j,k,l,m);
                    n(col_ind) = 1;
                end
            end
        end
    end
end

f = -n(:); % make it a minimizing function

x = intlinprog(f, 1:729, [], [], A, b, lb, ub);

M_sol = zeros(9,9);

% reconstruct the final Sudoku matrix
for i=1:3
    for j=1:3
        for k=1:3
            for l=1:3
                p = 3*(i-1) + k;
                q = 3*(j-1) + l;
                
                cell_vals = zeros(9,1); % find the value of each cell
                for m=1:9
                    col_ind = col_map(i,j,k,l,m);
                    cell_vals(m) = x(col_ind);
                end

                [~, num] = max(cell_vals); % get the value
                M_sol(p,q) = num;
            end
        end
    end
end



% Matrix column mapping
function [ind] = col_map(i,j,k,l,m)
    ind = (i-1)*243 + (j-1)*81 + (k-1)*27 + (l-1)*9 + (m-1) + 1;
end


                    
