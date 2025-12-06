module Creators
  class ProfilesController < ApplicationController
    # Show creator's public profile page
    def show
      # @creator is already set by set_creator_from_subdomain in ApplicationController

      # Get creator's products with tiers and pricing
      @products = @creator.products
        .where(status: "published", deleted_at: nil)
        .includes(tiers: :prices)
        .order(created_at: :desc)

      # Get recent posts (public or accessible)
      @recent_posts = @creator.posts
        .where(status: "published")
        .where("published_at <= ?", Time.current)
        .where(deleted_at: nil)
        .order(published_at: :desc)
        .limit(10)

      render inertia: "Creators/Profile", props: {
        creator: @creator.as_json(
          only: [:id, :username, :name, :bio, :external_id],
          methods: [:avatar_url, :cover_image_url, :display_name],
          include: {
            creator_profile: {
              only: [:primary_color, :secondary_color, :font_family, :about, :twitter_url, :instagram_url, :youtube_url, :website_url]
            }
          }
        ),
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
        ),
        recentPosts: @recent_posts.as_json(
          only: [:id, :title, :excerpt, :published_at, :slug],
          methods: [:cover_image_url]
        )
      }
    end
  end
end
