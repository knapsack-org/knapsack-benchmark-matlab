function [x, energy, stats] = kb_qubo_matlab_stats(best, iterations, opts, v, w, C, Q, c, d, working_memory_bytes)
  n = numel(v);
  Wb = w(:)' * best;
  x = [best; kb_qubo_matlab_encode_slack(max(0, C - Wb) * (Wb <= C), C)];
  energy = x' * Q * x + c' * x + d;
  total_iter = sum(iterations);
  restarts = numel(iterations);
  tenure = opts.tenure_min + round(n / 10);
  stats = struct('iterations', total_iter, 'restarts', restarts, 'tenure', tenure, ...
                 'move_evaluations', total_iter * n, 'working_memory_bytes', working_memory_bytes);
end
