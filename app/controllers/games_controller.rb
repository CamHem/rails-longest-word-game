require 'open-uri'
require 'json'

class GamesController < ApplicationController
  def new
    @letters = (Array.new(10) { ('A'..'Z').to_a.sample })
  end

  def score
    if included?(params[:word].upcase, params[:letters])
      if english_word?(params[:word])
        @result = "Congratulations! #{params[:word]} is a valid English word. You get #{score} points!"
        else
          @result = "Sorry, #{params[:word]} is not an English word"
        end
    else
      @result = "Sorry, this word doesn't match with the letters in the grid"
    end
  end

  def included?(word, grid)
    word.chars.all? { |letter| word.count(letter) <= grid.count(letter) }
  end

  def english_word?(word)
    response = URI.parse("https://dictionary.lewagon.com/#{word}")
    json = JSON.parse(response.read)
    return json['found']
  end


end
