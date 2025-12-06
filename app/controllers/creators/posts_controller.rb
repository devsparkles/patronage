module Creators
  class PostsController < ApplicationController
    before_action :set_post, only: [:show]

    # List all posts for a creator
    def index
      @posts = @creator.posts
        .where(status: "published")
        .where("published_at <= ?", Time.current)
        .where(deleted_at: nil)
        .order(published_at: :desc)
        .page(params[:page])
        .per(20)

      render inertia: "Creators/Posts/Index", props: {
        posts: @posts.as_json(
          only: [:id, :title, :excerpt, :published_at, :slug],
          methods: [:cover_image_url]
        ),
        pagination: {
          current_page: @posts.current_page,
          total_pages: @posts.total_pages,
          total_count: @posts.total_count
        }
      }
    end

    # Show individual post
    def show
      # Check if user has access to this post based on tier
      unless can_access_post?(@post)
        redirect_to creators_root_path, alert: "You need an active subscription to view this post"
        return
      end

      render inertia: "Creators/Posts/Show", props: {
        post: @post.as_json(
          only: [:id, :title, :content, :published_at, :slug],
          methods: [:cover_image_url],
          include: {
            tier: { only: [:id, :name] },
            product_files: {
              only: [:id, :display_name, :file_type, :file_size, :external_id]
            }
          }
        )
      }
    end

    private

    def set_post
      @post = @creator.posts
        .where(status: "published")
        .where("published_at <= ?", Time.current)
        .where(deleted_at: nil)
        .find_by!(slug: params[:slug])
    rescue ActiveRecord::RecordNotFound
      redirect_to creators_root_path, alert: "Post not found"
    end

    def can_access_post?(post)
      # Public posts (no tier restriction)
      return true if post.tier_id.nil?

      # Creator can always see their own posts
      return true if current_user && current_user.id == @creator.id

      # Check if current user has active subscription to required tier or higher
      return false unless current_user

      current_user.subscriptions_as_subscriber
        .where(status: "active", creator_id: @creator.id, product_id: post.product_id)
        .where(deleted_at: nil)
        .where("tier_id >= ?", post.tier_id)
        .exists?
    end
  end
end
