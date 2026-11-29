function [items, info] = kp_algo_dp_main(v, w, C, varargin)
%KP_ALGO_DP_MAIN  Exact 0-1 knapsack by dynamic programming, O(n*C).
%   [ITEMS, INFO] = KP_ALGO_DP_MAIN(V, W, C) (settings, seed and phase marks are accepted and not used;
%   no ~ placeholders: Octave would add an ans variable to the whos memory count).
%   Integer weights and capacity required. ITEMS are 1-based indices.
%   One row of best values is updated per item; the backtrack reads a logical take table
%   (one byte per cell: item i strictly improves capacity j), not a full table of doubles,
%   so items and optimum are those of the full table at an eighth of its memory.
%   INFO.value = optimum; INFO.operations = table cells computed (n * (C + 1));
%   INFO.working_memory_bytes = bytes of the function's arrays (take table included).
  n = numel(v);
  C = floor(C);
  best = zeros(1, C + 1);                  % best(j+1): best value so far at capacity j
  take = false(C + 1, n);                  % take(j+1, i): item i taken at capacity j (columns: contiguous writes)
  for i = 1:n
    wi = w(i);
    if wi <= C
      % Explicit colon ranges, not an index vector j: about six times faster in Octave at large C.
      old = best(wi + 1:C + 1);
      cand = best(1:C + 1 - wi) + v(i);
      better = cand > old;
      take(wi + 1:C + 1, i) = better;
      old(better) = cand(better);
      best(wi + 1:C + 1) = old;
    end
  end
  value = best(C + 1);
  sel = false(1, n);
  j = C;
  for i = n:-1:1
    if take(j + 1, i)
      sel(i) = true;
      j = j - w(i);
    end
  end
  items = find(sel);

  if nargout > 1
    info = struct();
    info.operations = n * (C + 1);
    vars = whos();
    info.working_memory_bytes = sum([vars.bytes]);
    info.value = value;
  end
end
