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

function print_table(T, sep, sep2)
  local n = #T
  if n == 0 then
    return ""
  end
  if n == 1 then
    return T[1]
  end
  --
  return table.concat(T, sep, 1, n - 1) .. sep2 .. T[n]
end