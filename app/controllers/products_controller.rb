class ProductsController < ApplicationController
  before_action :shopify_session, only: %i[index create ]
  def index
        @products = ShopifyAPI::Product.all(session: @session)
    @count = ShopifyAPI::Product.count(session: @session)
    puts "count is:#{@count.body['count']}"
    if @products.present?
      render json: @products
    end
  end

  def show
  end

  def create
  end



  private



    def shopify_session
      @session = ShopifyAPI::Auth::Session.new(
        shop: ENV['SHOPIFY_SHOP'],
        access_token: ENV['SHOPIFY_ACCESS_TOKEN'],
      )
    end
end
