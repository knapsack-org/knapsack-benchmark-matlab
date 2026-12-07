function L = kp_algo_qaoa_a10_loader()
%KP_ALGO_QAOA_A10_LOADER  Identity of 'qaoa_a10' for KB_DISCOVER_ALGORITHMS.
  L = struct();
  L.id = 'qaoa_a10';                    % must equal the folder name
  L.label = 'QAOA A10 (Simulated)';
  L.description = ['Heuristic (quantum computing experiments): the knapsack written as a QUBO, solved by a ' ...
                   'simulated QAOA (state vector of 2^N amplitudes, N = items + slack bits), then decoded ' ...
                   'and repaired. Instances above max_qubits stop the run. Same code as QAOA, with its own QUBO module (kb_qaoa_a10_knapsack2qubo).'];
  L.short_label = 'QAOA A10';             % algorithm chip in Knapview
  L.exact = false;
  L.reference = false;
  L.available = @() true;
  L.environment = @() struct();         % nothing to add to environment.algorithms
end
