class Attendance < ApplicationRecord
  belongs_to :user
  belongs_to :event

    # Quand une Attendance est créée, on appelle la méthode juste après (hook)
  after_create :notify_admin
  
  def notify_admin
    UserMailer.attendance_notification(self).deliver_now
  end

  validates :user, :event, presence: true
end
