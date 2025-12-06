class ApplicationController < ActionController::Base
  # Devise configuration
  before_action :configure_permitted_parameters, if: :devise_controller?

  # Subdomain handling
  before_action :set_creator_from_subdomain

  # Share authentication and flash data with Inertia
  inertia_share do
    {
      auth: {
        user: current_user&.as_json(
          only: [:id, :email, :username, :name, :bio, :external_id],
          methods: [:avatar_url, :cover_image_url, :is_creator?, :display_name]
        )
      },
      creator: @creator&.as_json(
        only: [:id, :username, :name, :bio, :external_id],
        methods: [:avatar_url, :cover_image_url, :display_name],
        include: { creator_profile: { only: [:primary_color, :secondary_color, :font_family] } }
      ),
      flash: {
        success: flash[:success],
        error: flash[:error],
        alert: flash[:alert],
        notice: flash[:notice]
      }
    }
  end

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  protected

  # Set creator from subdomain for creator pages
  def set_creator_from_subdomain
    return unless request.subdomain.present? && !%w[www api admin].include?(request.subdomain)

    @creator = User.alive.find_by(username: request.subdomain)
    unless @creator
      # If creator not found, redirect to main site or show 404
      redirect_to root_url(subdomain: false), alert: "Creator not found" and return
    end
  end

  # Permit additional parameters for Devise
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username, :name])
    devise_parameter_sanitizer.permit(:sign_in, keys: [:login])
    devise_parameter_sanitizer.permit(:account_update, keys: [:username, :name, :bio, :avatar, :cover_image])
  end
end
