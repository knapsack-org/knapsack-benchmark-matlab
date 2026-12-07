function [x, energy, stats] = kb_qaoa_a10_stats(best, evaluations, v, w, C, Q, c, d, working_memory_bytes)
  Wb = w(:)' * best;
  x = [best; kb_qaoa_a10_encode_slack(max(0, C - Wb) * (Wb <= C), C)];
  energy = x' * Q * x + c' * x + d;
  stats = struct('iterations', evaluations, 'move_evaluations', evaluations, ...
                 'working_memory_bytes', working_memory_bytes);
end
