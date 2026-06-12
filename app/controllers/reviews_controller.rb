class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_review, only: %i[ edit update destroy ]

  def create
    product_id = params[:review][:product_id]
    product_obj = Product.find(product_id)
    @review = Review.new(review_params)
    @review.user = current_user
    @review.product = product_obj

    if @review.save
      redirect_to shopper_product_path(id: @review.product.id), notice: "Review submitted!"
    else
      redirect_to shopper_product_path(id: @review.product.id), alert: @review.errors.full_messages.to_sentence
    end
  end

  def edit
  end

  def update
    if @review.update(review_params)
      redirect_to shopper_product_path(id: @review.product.id), notice: "Review updated!"
    else
      redirect_to shopper_product_path(id: @review.product.id), alert: @review.errors.full_messages.to_sentence
    end
  end

  def destroy
    product = @review.product

    if @review.user != current_user
      redirect_to shopper_product_path(id: @review.product.id), notice: "You can't delete others' posts!"
    else
      @review.destroy!
      redirect_to shopper_product_path(id: @review.product.id), notice: "Review was successfully destroyed."
    end
  end

  private
    def set_review
      @review = Review.find(params.expect(:id))
    end

    def review_params
      params.expect(review: [ :rating, :comment, :product_id ])
    end
end
