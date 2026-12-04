function c = kp_algo_qubo_b_config()
%KP_ALGO_QUBO_B_CONFIG  Settings of 'qubo_b' (block cfg.qubo_b of BENCHMARK_CONFIG).
  c = struct();
  tabu = struct();
  tabu.restarts = 20;           % independent tabu searches from random starts
  tabu.max_iter_factor = 100;   % iterations per restart = factor * N (N = items)
  tabu.stall_factor = 20;       % stop a restart after factor * N iterations without improvement
  tabu.tenure_min = 10;         % tabu tenure = tenure_min + round(N / 10)
  c.tabu = tabu;
  c.repeats = 1;                % deterministic and slow: 1 run
end
