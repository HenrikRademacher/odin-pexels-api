class StaticPagesController < ApplicationController
  def index
    if params[:collection] && params[:page]
      puts params[:collection]
      puts params[:page]
      @pexels = Pexels.new
      @result = JSON.parse(@pexels.collection(params[:collection], params[:page]))
    end
  end
end
