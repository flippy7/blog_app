# app/models/post.rb
class Post < ApplicationRecord
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :body, presence: true, length: { minimum: 10 }

  def excerpt(length = 150)
    body.length > length ? "#{body[0..length]}..." : body
  end
end
