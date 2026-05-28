# Substrings

![Ruby](https://img.shields.io/badge/Ruby-CC342D?style=flat&logo=ruby&logoColor=white)
![The Odin Project](https://img.shields.io/badge/The%20Odin%20Project-Curriculum-brightgreen)

## Description

A Ruby implementation of the Substrings project built as part of [The Odin Project](https://www.theodinproject.com/) curriculum. Given an input string and a dictionary of valid substrings, the method returns a hash listing every dictionary word found inside the input and how many times it appears.

---

## Table of Contents

- [Usage](#usage)
- [Examples](#examples)
- [How It Works](#how-it-works)
- [Installation](#installation)
- [What I Learned](#what-i-learned)

---

## Usage

```ruby
dictionary = [
  "below", "down", "go", "going", "horn", "how",
  "howdy", "it", "i", "low", "own", "part", "partner", "sit"
]

substrings("below", dictionary)
substrings("Howdy partner, sit down! How's it going?", dictionary)
```

---

## Examples

```ruby
> substrings("below", dictionary)
=> { "below" => 1, "low" => 1 }

> substrings("Howdy partner, sit down! How's it going?", dictionary)
=> { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1,
     "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }
```

---

## How It Works

1. The input string(s) are downcased and joined into a single string
2. Each dictionary word is checked against the input string using `include?`
3. For every match, `scan` collects all occurrences into an array
4. `.length` counts how many times it was found
5. Results are stored in a hash and returned

```ruby
def substrings(*string, dictionary)
  key = Array.new(string.each { |w| w.downcase }).join(" ")
  result = {}

  dictionary.each do |word|
    if key.include?(word)
      result[word] = key.scan(word).length
    end
  end

  result
end
```

---

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/substrings.git
```

2. Navigate into the project:
```bash
cd substrings
```

3. Run the file:
```bash
ruby substrings.rb
```

> No gems or dependencies required — pure Ruby.

---

## What I Learned

- How to iterate over a dictionary and check matches against an input string
- The difference between `String#count` (counts characters) and `String#scan` (counts substring occurrences)
- How `scan` returns an array of matches, making `.length` the natural way to count occurrences
- How to build a hash incrementally inside an `each` loop using `result[key] = value`
- How to use the `*` splat operator to accept multiple string arguments
- The importance of iteration direction — iterating over the dictionary, not the input string

---

## Acknowledgements

Built as part of the [Ruby Programming path](https://www.theodinproject.com/paths/full-stack-ruby-on-rails/courses/ruby) on The Odin Project.