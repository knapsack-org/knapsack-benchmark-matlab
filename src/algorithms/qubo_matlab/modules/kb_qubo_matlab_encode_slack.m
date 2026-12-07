function bits = kb_qubo_matlab_encode_slack(s, M)
  k = max(1, ceil(log2(M + 1)));
  r = M - (2^(k-1) - 1);
  bits = zeros(k, 1);
  if s > 2^(k-1) - 1
    bits(k) = 1;
    s = s - r;
  end
  for j = 1:k-1
    bits(j) = mod(floor(s / 2^(j-1)), 2);
  end
end
