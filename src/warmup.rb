def fib(n)
  # Return first n Fibonacci numbers
  return [] if n == 0
  return [0] if n == 1
  fibs = [0, 1]
  (n - 2).times { fibs << fibs[-1] + fibs[-2] }
  fibs
end

def isPalindrome(n)
  str = n.to_s
  str == str.reverse
end

def nthmax(n, a)
  sorted = a.uniq.sort.reverse
  sorted[n]
end

def freq(s)
  return "" if s.empty?
  counts = Hash.new(0)
  s.each_char { |c| counts[c] += 1 }
  counts.max_by { |_, v| v }[0]
end

def zipHash(arr1, arr2)
  return nil if arr1.length != arr2.length
  Hash[arr1.zip(arr2)]
end

def hashToArray(hash)
  hash.keys.map { |k| [k, hash[k]] }
end