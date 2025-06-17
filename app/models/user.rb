class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  after_create :send_welcome_email

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_now
  end

 # 🔗 Relations :

  # Un user peut participer à plusieurs événements (via Attendance)
  has_many :attendances, dependent: :destroy
  has_many :events_attended, through: :attendances, source: :event

   # Un user peut aussi être l'admin (organisateur) de plusieurs événements
   has_many :admin_events, class_name: 'Event', foreign_key: 'admin_id', dependent: :destroy
     # ✅ Validations :
  validates :first_name, :last_name, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
