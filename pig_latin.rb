#!/usr/bin/env ruby

class PigLatinTranslator
  attr_accessor :words, :result

  def self.change_first_letter_to_last(word)
    word[1..-1] + word[0]
  end

  def self.add_ay(word)
    word + "ay"
  end

  def self.start
    puts `clear`

    print "What would you like to translate?\n\n"

    words = gets.chomp

    translate(words)
  end

  def self.translate(words)
    if words == nil
      puts "No words to translate!"
    else
      word = words.split

      # Make an array with each word and process them individually
      result = word.each_with_object([]) do |word, array|
        array << add_ay(change_first_letter_to_last(word))
      end.join(" ")
    end

    output(result)
  end
  
  def self.output(result)
    puts `clear`

    puts result
  end
end

PigLatinTranslator.start()