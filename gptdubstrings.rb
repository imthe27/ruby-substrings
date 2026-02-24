def substrings(text, dictionary)
  down = text.downcase

  dictionary.each_with_object({}) do |sub, counts|
    n = down.scan(/(?=#{Regexp.escape(sub)})/).length
    counts[sub] = n if n.positive?
  end
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

result = substrings("Howdy partner, sit down! How's it going?", dictionary)
p result