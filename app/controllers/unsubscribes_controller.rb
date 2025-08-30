class UnsubscribesController < ApplicationController
  def show
    @subscriber = Subscriber.find_by(token: params[:token])
    if @subscriber
      @subscriber.destroy
      redirect_to root_path, notice: "You have been unsubscribed."
    else
      redirect_to root_path, alert: "Invalid unsubscribe link."
    end
  end
end
