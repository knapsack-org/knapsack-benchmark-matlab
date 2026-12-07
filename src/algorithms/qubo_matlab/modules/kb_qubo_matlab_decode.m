function sol = kb_qubo_matlab_decode(x, v, w, C)
  n = numel(v);
  take = round(x(1:n))' > 0;
  sol = struct();
  sol.items = find(take);
  sol.value = sum(v(take));
  sol.weight = sum(w(take));
  sol.feasible = sol.weight <= C;
  sol.repaired = false;

  if ~sol.feasible
    sol.repaired = true;
    ratio = v ./ w;
    while sum(w(take)) > C
      idx = find(take);
      [~, worst] = min(ratio(idx));
      take(idx(worst)) = false;
    end
  end
  sol.final_items = find(take);
  sol.final_value = sum(v(take));
  sol.final_weight = sum(w(take));
end
