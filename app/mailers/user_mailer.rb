class UserMailer < ApplicationMailer
  default from: 'noreply@eventbrite.fr'

 
  # Méthode qui envoie un mail à l'admin quand une participation est créée
  def attendance_notification(attendance)
    @attendance = attendance                # On récupère l’objet Attendance (le lien entre user et event)
    @event = attendance.event               # On va chercher l’événement concerné
    @participant = attendance.user          # On récupère le user qui vient de s’inscrire
    @admin = @event.admin                   # Et on récupère l’admin (le créateur de l’event)
   # Envoie de l'e-mail
    mail(to: @admin.email, subject: "🎫 Nouvelle inscription à ton événement : #{@event.title}")
  end



  def welcome_email(user)
    @user = user
    @url = 'http://localhost:3000/login'
    mail(to: @user.email, subject: 'Bienvenue chez Eventbrite ! 🎉')
  end
end
