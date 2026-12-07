function [Q, c, d, k] = kb_qaoa_a10_knapsack2qubo(v, w, M, penalty)
  if nargin < 4
    penalty = 1;
  end
  v = v(:);
  w = w(:);
  M = floor(M);
  k = max(1, ceil(log2(M + 1)));
  b = [2 .^ (0:k-2), M - (2^(k-1) - 1)]';
  a = [w; b];
  Q = penalty * (a * a');
  Q(1:size(Q, 1) + 1:end) = 0;
  c = [-v; zeros(k, 1)] + penalty * (a .^ 2 - 2 * M * a);
  d = penalty * M ^ 2;
  % ## Start : greedy search (kb_qaoa_a10_greedy: copy of kb_qubo_a10_greedy, formerly kb_qc_greedy) ##
  % greedy_items = kb_qaoa_a10_greedy(v, w, M);
  % ## End : greedy search ##
end
