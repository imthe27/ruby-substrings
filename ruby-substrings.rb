dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(str, dic)
  str.downcase!
  arr = str.split(/\W+/)
  str = dic.to_h { |e|
    [e, arr.count{|ele| ele.include?(e)}]
  }
  str.delete_if {|key, value| value === 0 }
  p str
end

substrings("Howdy partner, sit down! How's it going?", dictionary)