function [items, info] = kp_algo_qubo_matlab_main(v, w, C, acfg, seed, mark)
  if nargin < 6
    mark = @(name) [];
  end
  penalty = max(v) + 1;
  tabu = acfg.tabu;
  tabu.seed = seed;

  [Q, c, d, slack_bits] = kb_qubo_matlab_knapsack2qubo(v, w, C, penalty);
  mark('build');

  [x, energy, stats] = kb_qubo_matlab_solve(v, w, C, penalty, Q, c, d, tabu);
  mark('solve');

  sol = kb_qubo_matlab_decode(x, v, w, C);
  mark('decode');

  items = sol.final_items;
  info = struct('penalty', penalty, 'variables', numel(c), 'slack_bits', slack_bits, ...
                'model_memory_bytes', kb_bytes(Q, c, d), 'energy', energy, ...
                'iterations', stats.iterations, 'move_evaluations', stats.move_evaluations, ...
                'working_memory_bytes', stats.working_memory_bytes);
  info.sol = sol;
end
