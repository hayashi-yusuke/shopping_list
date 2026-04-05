class ItemsController < ApplicationController
  def index
    @items = Item.all
  end

  def create
    Item.create(name: params[:name])
    redirect_to items_path
  end

  def destroy
    Item.find(params[:id]).destroy
    redirect_to items_path
  end
end
