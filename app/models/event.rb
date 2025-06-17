class Event < ApplicationRecord
  # 🔗 Relations :

  # L'admin (organisateur) est un User
  belongs_to :admin, class_name: 'User'

   # L'événement peut avoir plusieurs inscriptions
   has_many :attendances, dependent: :destroy
   has_many :participants, through: :attendances, source: :user

     # ✅ Validations :

  validates :start_date, :duration, :title, :description, :price, :location, presence: true
  validates :duration, numericality: { greater_than: 0 }
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end
