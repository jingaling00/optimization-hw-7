A = zeros(1024, 4096);
b = ones(1024,1);
lb = zeros(4096,1);
ub = ones(4096,1);

% Building A
% First family: each cell has 1 number
row_ind = 0;
for i=1:4
    for j=1:4
        for k=1:4
            for l=1:4
                row_ind = row_ind + 1;
                for m=1:16
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Second family: every small tic-tac-toe grid has 1 of each integer
for i=1:4
    for j=1:4
        for m=1:16
            row_ind = row_ind + 1;
            for k=1:4
                for l=1:4
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Third family: every column has 1 of each integer
for i=1:4
    for k=1:4
        for m=1:16
            row_ind = row_ind + 1;
            for j=1:4
                for l=1:4
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end

% Fourth family: each row has 1 of each integer
for j=1:4
    for l=1:4
        for m=1:16
            row_ind = row_ind + 1;
            for i=1:4
                for k=1:4
                    col_ind = col_map(i,j,k,l,m);
                    A(row_ind, col_ind) = 1;
                end
            end
        end
    end
end


M = Mx;

% Building cost function
n = zeros(4096,1);

% Vector with entries of 1 where entries of M are nonzero
for i=1:4
    for j=1:4
        for k=1:4
            for l=1:4
                p = 4*(i-1) + k;
                q = 4*(j-1) + l;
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

x = intlinprog(f, 1:4096, [], [], A, b, lb, ub);

M_sol = zeros(16,16);

% reconstruct the final Sudoku matrix
for i=1:4
    for j=1:4
        for k=1:4
            for l=1:4
                p = 4*(i-1) + k;
                q = 4*(j-1) + l;
                
                cell_vals = zeros(16,1); % find the value of each cell
                for m=1:16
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
    ind = (i-1)*1024 + (j-1)*256 + (k-1)*64 + (l-1)*16 + (m-1) + 1;
end


                    
