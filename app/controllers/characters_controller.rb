# frozen_string_literal: true

class CharactersController < ApplicationController
  before_action :authorize_request

  def index
    render json: @current_user&.characters, status: :ok
  end

  def create
    @character = @current_user.characters.new(character_params)

    if @character.save
      render json: {
        name: @character.name,
        details: [
          species: @character.species,
          level: @character.level,
          stats: @character.stats
        ]
      }, status: :ok
    else
      render json: { error: @character.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def get_character
    name = params.extract_value(:name)[0]
    @character = @current_user&.characters&.find_by(name: name)
    puts "#{@character.name} #{name}"
    if @character.name == name
      render json: {
        name: @character.name,
        details: [
          species: @character.species,
          level: @character.level,
          stats: @character.stats
        ]
      }, status: :ok
    else
      render json: {
        error: "Der Character existiert nicht."
      }, status: :bad_request
    end
  end

  def species
    render json: {
      'species': %w[Elf Umi Graborks Zwerg Kobold Höhlenkobold Wyrm Dornwirbel-Wyrm Jurrae Riese
      Zyklopen Oni Yeti Mykolit Geocira Deathreeve-Mykolit Kolossus Mensch Avena Haedian Divin Ferus]
    }, status: :ok
  end

  private
  def character_params
    params.require(:character).permit(:name, :species)
  end

end
