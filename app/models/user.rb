class User < ApplicationRecord
   has_credits
   after_create :give_signup_bonus
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
 
 def self.ransackable_attributes(auth_object = nil) 
 %w[id email created_at updated_at] 
 end

  private 
  def give_signup_bonus
    give_credits(100, reason: "signup_bonus")
  end
end
