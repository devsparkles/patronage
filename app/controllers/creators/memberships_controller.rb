module Creators
  class MembershipsController < ApplicationController
    before_action :authenticate_user!

    # Show membership subscription page
    def new
      @products = @creator.products
        .where(status: "published", deleted_at: nil)
        .includes(tiers: :prices)
        .order(created_at: :desc)

      render inertia: "Creators/Memberships/New", props: {
        products: @products.as_json(
          only: [:id, :name, :description, :external_id],
          include: {
            tiers: {
              only: [:id, :name, :description, :benefits],
              include: {
                prices: {
                  only: [:id, :amount_cents, :currency, :recurrence]
                }
              }
            }
          }
        )
      }
    end

    # Create subscription
    def create
      # This will be implemented in Phase 4 with Stripe integration
      # For now, just redirect with a message
      redirect_to creators_root_path, notice: "Subscription creation will be implemented with Stripe integration"
    end
  end
end
