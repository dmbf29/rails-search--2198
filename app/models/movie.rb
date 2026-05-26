class Movie < ApplicationRecord
  belongs_to :director
  include PgSearch::Model

  # Movie.search('batman')
  pg_search_scope :search,
                  against: %i[title synopsis],
                  associated_against: {
                    director: %i[first_name]
                  },
                  using: {
                    tsearch: { prefix: true }
                  }
end
