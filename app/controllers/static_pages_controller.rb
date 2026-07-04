class StaticPagesController < ApplicationController
  def index
    if params[:collection] && params[:page]
      puts params[:collection]
      puts params[:page]
    end
  end
end
