function L = kp_algo_qaoa_loader()
%KP_ALGO_QAOA_LOADER  Identity of 'qaoa' for KB_DISCOVER_ALGORITHMS.
  L = struct();
  L.id = 'qaoa';                    % must equal the folder name
  L.label = 'QAOA (Simulated)';
  L.description = ['Heuristic (quantum computing experiments): the knapsack written as a QUBO, solved by a ' ...
                   'simulated QAOA (state vector of 2^N amplitudes, N = items + slack bits), then decoded ' ...
                   'and repaired. Instances above max_qubits stop the run.'];
  L.short_label = 'QAOA';             % algorithm chip in Knapview
  L.exact = false;
  L.reference = false;
  L.available = @() true;
  L.environment = @() struct();         % nothing to add to environment.algorithms
end
