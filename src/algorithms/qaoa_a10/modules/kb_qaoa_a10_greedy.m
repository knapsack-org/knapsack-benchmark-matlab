function [items, info] = kb_qaoa_a10_greedy(v, w, C, ~, ~, ~)
  v = v(:)';
  w = w(:)';
  n = numel(v);
  [~, order] = sort(-(v ./ w));
  take = false(1, n);
  room = C;
  for i = order
    if w(i) <= room
      take(i) = true;
      room = room - w(i);
    end
  end
  greedy_value = sum(v(take));

  fits = find(w <= C);
  single = 0;
  single_value = 0;
  if ~isempty(fits)
    [single_value, k] = max(v(fits));
    single = fits(k);
  end
  chose_single = single_value > greedy_value;
  if chose_single
    take = false(1, n);
    take(single) = true;
  end
  items = find(take);

  info = struct('operations', n, 'greedy_value', greedy_value, 'single_value', single_value, ...
                'chose_single', chose_single, 'working_memory_bytes', kb_bytes(v, w, order, take));
end
