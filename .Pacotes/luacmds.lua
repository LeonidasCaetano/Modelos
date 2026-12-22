function formatar_n_casas(amount,n_casas)
  local formatted = string.gsub(string.format("%."..n_casas.."f",amount),"%.",",")
  while true do
    formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1.%2')
    if (k==0) then
      break
    end
  end
  return formatted
end

function print_table(T, sep, sep2, fn)
  local n = #T
  if n == 0 then 
    return "" 
  end

  sep = sep or ", "
  sep2 = sep2 or sep
  fn = fn or tostring

  if n == 1 then
    return fn(T[1])
  end

  local out = {}
  for i = 1, n do
    out[i] = fn(T[i])
  end

  return table.concat(out, sep, 1, n - 1) .. sep2 .. out[n]
end