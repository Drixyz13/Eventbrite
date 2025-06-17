class ApplicationController < ActionController::Base
  # 🔒 Avant toute action, si on est dans un contrôleur Devise,
  # exécute la méthode "configure_permitted_parameters"
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected # 🔐 Les méthodes qui suivent sont accessibles dans les sous-classes (ex: UsersController)

  def configure_permitted_parameters
    # 🧾 On définit les attributs qu'on veut ajouter (personnalisés)
    added_attrs = [:first_name, :last_name, :email, :password, :password_confirmation]

    # 🔓 Autorise ces champs lors de l'inscription (sign_up)
    devise_parameter_sanitizer.permit(:sign_up, keys: added_attrs)

    # 🔧 Autorise aussi ces champs lors de la mise à jour du profil (account_update)
    devise_parameter_sanitizer.permit(:account_update, keys: added_attrs)
  end
end