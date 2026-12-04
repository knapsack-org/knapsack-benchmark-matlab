function stats = kb_qubo_b_stats(iterations, restarts, tenure, n, working_memory_bytes)
  stats = struct('iterations', iterations, 'restarts', restarts, 'tenure', tenure, ...
                 'move_evaluations', iterations * n, 'working_memory_bytes', working_memory_bytes);
end
