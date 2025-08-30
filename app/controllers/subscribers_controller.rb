class SubscribersController < ApplicationController
  before_action :set_product

  def create
    @product.subscribers.find_or_create_by(email: subscriber_params[:email])
    redirect_to @product, notice: "You have subscribed successfully."
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def subscriber_params
    params.require(:subscriber).permit(:email)
  end
end
