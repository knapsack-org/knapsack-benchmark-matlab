function c = kp_algo_qaoa_a10_config()
%KP_ALGO_QAOA_A10_CONFIG  Settings of 'qaoa_a10' (block cfg.qaoa_a10 of BENCHMARK_CONFIG).
  c = struct();
  qaoa = struct();
  qaoa.layers = 2;              % QAOA depth p (cost + mixer layers)
  qaoa.shots = 200;             % states sampled from the final state vector
  qaoa.grid = 12;               % grid points per angle in the layer-by-layer search
  qaoa.refine = 4;              % rounds of +-h coordinate moves (h halved each round)
  qaoa.max_qubits = 20;         % N = items + slack bits; 2^N amplitudes (20 -> ~16 MB); larger is an error
  c.qaoa = qaoa;
  c.repeats = 1;                % deterministic and slow: 1 run
end
