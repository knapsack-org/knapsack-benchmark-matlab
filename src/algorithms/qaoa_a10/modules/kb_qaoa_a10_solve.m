function [x, energy, stats] = kb_qaoa_a10_solve(v, w, C, penalty, Q, c, d, opts)
  % ## Start : Implementation using the native Matlab "QUBO" and "Knapsack2qubo" modules ##
  n = numel(v);
  % qprob = kb_qaoa_a10_knapsack2qubo(v, w, C, penalty);
  % result = solve(qprob, Algorithm=qaoa(NumLayers=opts.layers, NumShots=opts.shots));
  % vars = whos();
  % [x, energy, stats] = kb_qaoa_a10_stats(result.BestX(1:n), result.AlgorithmResult.AlgorithmInformation.Output.funcCount, ...
  %                                  v, w, C, Q, c, d, sum([vars.bytes]));
  % ## end: Implementation using the native Matlab "QUBO" and "Knapsack2qubo" modules ##
  % ## qubo2sack custom implementation - Start ##
  [x, energy, stats] = kb_qaoa_a10_simulate(Q, c, d, opts);
  % ## qubo2sack custom implementation - End##
end
