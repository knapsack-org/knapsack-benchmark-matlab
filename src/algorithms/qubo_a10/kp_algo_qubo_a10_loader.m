function L = kp_algo_qubo_a10_loader()
%KP_ALGO_QUBO_A10_LOADER  Identity of 'qubo_a10' for KB_DISCOVER_ALGORITHMS.
  L = struct();
  L.id = 'qubo_a10';                    % must equal the folder name
  L.label = 'QUBO A10 + Tabu Search';
  L.description = ['Heuristic (quantum computing experiments): today the QUBO MATLAB code, the ' ...
                   'knapsack written as a QUBO minimised by a multi-start tabu search, then decoded ' ...
                   'and repaired. Its modules also hold a simulated QAOA and a ratio greedy.'];
  L.short_label = 'QUBO A10';             % algorithm chip in Knapview
  L.exact = false;
  L.reference = false;
  L.available = @() true;
  L.environment = @() struct();         % nothing to add to environment.algorithms
end
