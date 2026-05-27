=begin  

#Assignment - Sub Strings

Implement a method substrings that takes a word as the first argument and then
an array of valid substrings (your dictionary) as the second argument. 
It should return a hash listing each substring (case insensitive) 
that was found in the original string and how many times it was found.

  > dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
  => ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
  > substrings("below", dictionary)
  => { "below" => 1, "low" => 1 }

Next, make sure your method can handle multiple words:

  > substrings("Howdy partner, sit down! How's it going?", dictionary)
  => { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }



  Quick Tips:

    Recall how to turn strings into arrays and arrays into strings.


=end 

# My process
# Breaking the string into an array
# compare the whole word with the dictionary to see if it's on the dictionary and create a hash with the count.
# iterating on this new array and putting the 

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(*string, dictionary)
  
  key = Array.new(string.each{|w| w.downcase}).join(" ")
  result = {}
  # key.each{|word|dictionary.include?(word)
  #    h = { word => dictionary.count(word)}
  # }

  dictionary.each do |word| 
    
    if key.include?(word)
    #result[word] = key.count(word)
    #result = { word => dictionary.count()} 
    result[word] = key.scan(word).length
    #result = {result[word] => key.count(word)} 
    end
  end
   result
end

substrings("below", dictionary)


# def substrings(*string, dictionary)
  
#   key = Array.new(string.each{|w| w.downcase}).join(" ")
#   result = {}
#   # key.each{|word|dictionary.include?(word)
#   #    h = { word => dictionary.count(word)}
#   # }

#   dictionary.each do |word| 
    
#     if key.include?(word)
#     #result[word] = key.count(word)
#     #result = { word => dictionary.count()} 
#     result[word] = key.scan(word).length
#     #result = {result[word] => key.count(word)} 
#     end
#   end
#    result
# end

# substrings("below", "low", dictionary)