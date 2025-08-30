class Subscriber < ApplicationRecord
   belongs_to :product

  has_secure_token :token
  before_validation :ensure_token

  private

  def ensure_token
    regenerate_token if token.blank?
  end

end
