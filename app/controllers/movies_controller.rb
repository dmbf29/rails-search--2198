class MoviesController < ApplicationController
  def index
    if params[:query].present?
      # @movies = Movie.where(title: params[:query])
      # @movies = Movie.where('title ILIKE ?', "%#{params[:query]}%")
      # @movies = Movie.where('title ILIKE ? OR synopsis ILIKE ?', "%#{params[:query]}%", "%#{params[:query]}%")
      # sql_query = 'title ILIKE :query OR synopsis ILIKE :query'
      # @movies = Movie.where(sql_query, query: "%#{params[:query]}%")
      # sql_query = <<~SQL
      #   title @@ :query
      #   OR synopsis @@ :query
      #   OR first_name @@ :query
      #   OR last_name @@ :query
      # SQL
      # @movies = Movie.joins(:director).where(sql_query, query: "%#{params[:query]}%")
      # 'SELECT * FROM movies JOIN directors ON directors.id = movies.director_id'
      @movies = Movie.search(params[:query])
    else
      @movies = Movie.all
    end
  end
end
