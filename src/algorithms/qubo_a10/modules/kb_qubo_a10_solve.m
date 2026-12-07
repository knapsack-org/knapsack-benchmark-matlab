function [x, energy, stats] = kb_qubo_a10_solve(v, w, C, penalty, Q, c, d, opts)
  % ## Start : Implementation using the native Matlab "QUBO" and "Knapsack2qubo" modules ##
  n = numel(v);
  % qprob = knapsack2qubo(v, w, C, Penalty=penalty);
  % result = solve(qprob, Algorithm=tabuSearch);
  % vars = whos();
  % [x, energy, stats] = kb_qubo_a10_stats(result.BestX(1:n), result.AlgorithmResult.TabuIterations, ...
  %                                  opts, v, w, C, Q, c, d, sum([vars.bytes]));
  % qprob = knapsack2qubo(v, w, C, Penalty=penalty);
  % result = solve(qprob, Algorithm=qaoa(NumLayers=opts.qaoa.layers, NumShots=opts.qaoa.shots));
  % vars = whos();
  % [x, energy, stats] = kb_qubo_a10_stats(result.BestX(1:n), result.AlgorithmResult.AlgorithmInformation.Output.funcCount, ...
  %                                  opts, v, w, C, Q, c, d, sum([vars.bytes]));
  % No native greedy knapsack in MATLAB: kb_qubo_a10_greedy
  % best = zeros(n, 1);
  % best(kb_qubo_a10_greedy(v, w, C)) = 1;
  % vars = whos();
  % [x, energy, stats] = kb_qubo_a10_stats(best, n, opts, v, w, C, Q, c, d, sum([vars.bytes]));
  % ## end: Implementation using the native Matlab "QUBO" and "Knapsack2qubo" modules ##
  v = v(:);
  w = w(:);
  max_iter = opts.max_iter_factor * n;
  stall_limit = opts.stall_factor * n;
  tenure = opts.tenure_min + round(n / 10);
  starts = double(reshape(kb_lcg_states(kb_seed(opts.seed), opts.restarts * n), n, []) ...
                  / 2147483647 < 0.5);
  % ## qubo2sack custom implementation - Start ##
  [lane_e, lane_x, lane_it, lane_asp] = lanes(starts, v, w, C, penalty, max_iter, stall_limit, tenure);

  best = zeros(n, 1);
  best_e = 0;
  iters = zeros(1, opts.restarts);
  for r = 1:opts.restarts
    if lane_asp(r) >= best_e
      iters(r) = lane_it(r);
      if lane_e(r) < best_e
        best_e = lane_e(r);
        best = lane_x(:, r);
      end
    else
      [best_e, best, iters(r)] = restart(starts(:, r), best_e, best, v, w, C, penalty, max_iter, ...
                                         stall_limit, tenure);
    end
  end
  vars = whos();
  [x, energy, stats] = kb_qubo_a10_stats(best, iters, opts, v, w, C, Q, c, d, sum([vars.bytes]));
  % ## qubo2sack custom implementation - End##
end

function [best_e, best, it] = restart(x, best_e, best, v, w, C, penalty, max_iter, stall_limit, tenure)
  n = numel(v);
  W = w' * x;
  V = v' * x;
  e = -V + penalty * max(0, W - C)^2;
  run_best = e;
  if e < best_e
    best_e = e;
    best = x;
  end
  tabu_until = zeros(n, 1);
  stall = 0;

  for it = 1:max_iter
    s = 1 - 2 * x;
    W2 = W + s .* w;
    V2 = V + s .* v;
    delta = (-V2 + penalty * max(0, W2 - C) .^ 2) - e;
    allowed = (tabu_until < it) | (e + delta < best_e);
    if ~any(allowed)
      allowed = true(n, 1);
    end
    delta(~allowed) = Inf;
    [dmin, j] = min(delta);

    x(j) = x(j) + s(j);
    W = W2(j);
    V = V2(j);
    e = e + dmin;
    tabu_until(j) = it + tenure;

    if e < best_e
      best_e = e;
      best = x;
    end
    if e < run_best
      run_best = e;
      stall = 0;
    else
      stall = stall + 1;
      if stall > stall_limit
        break;
      end
    end
  end
end

function [lane_e, lane_x, lane_it, lane_asp] = lanes(x, v, w, C, penalty, max_iter, stall_limit, tenure)
  [n, R] = size(x);
  lane_e = zeros(1, R);
  lane_x = x;
  lane_it = zeros(1, R);
  lane_asp = Inf(1, R);
  id = 1:R;
  W = w' * x;
  V = v' * x;
  e = -V + penalty * max(0, W - C) .^ 2;
  run_best = e;
  own_e = e;
  own_x = x;
  asp = Inf(1, R);
  tabu_until = zeros(n, R);
  stall = zeros(1, R);
  for it = 1:max_iter
    s = 1 - 2 * x;
    W2 = W + s .* w;
    V2 = V + s .* v;
    delta = (-V2 + penalty * max(0, W2 - C) .^ 2) - e;
    [dall, k] = min(delta, [], 1);
    k = k + n * (0:numel(id) - 1);
    tabu = tabu_until >= it;
    none = all(tabu, 1);
    a = tabu(k) & ~none & (e + dall < own_e);
    asp(a) = min(asp(a), e(a) + dall(a));
    delta(tabu & ~none) = Inf;
    [dmin, k] = min(delta, [], 1);
    k = k + n * (0:numel(id) - 1);

    x(k) = x(k) + s(k);
    W = W2(k);
    V = V2(k);
    e = e + dmin;
    tabu_until(k) = it + tenure;

    b = e < own_e;
    own_e(b) = e(b);
    own_x(:, b) = x(:, b);
    b = e < run_best;
    run_best(b) = e(b);
    stall(b) = 0;
    stall(~b) = stall(~b) + 1;
    b = stall > stall_limit;
    if any(b)
      lane_e(id(b)) = own_e(b);
      lane_x(:, id(b)) = own_x(:, b);
      lane_it(id(b)) = it;
      lane_asp(id(b)) = asp(b);
      b = ~b;
      id = id(b);
      if isempty(id)
        return;
      end
      x = x(:, b);
      W = W(b);
      V = V(b);
      e = e(b);
      run_best = run_best(b);
      own_e = own_e(b);
      own_x = own_x(:, b);
      asp = asp(b);
      tabu_until = tabu_until(:, b);
      stall = stall(b);
    end
  end
  lane_e(id) = own_e;
  lane_x(:, id) = own_x;
  lane_it(id) = floor(max_iter);
  lane_asp(id) = asp;
end
