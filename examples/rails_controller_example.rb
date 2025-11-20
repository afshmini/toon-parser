# Example Rails Controller using TOON format
# Place this in app/controllers/api/users_controller.rb

class Api::UsersController < ApplicationController
  # Set TOON as default format for this controller
  before_action :set_toon_format

  def index
    @users = User.all
    # Render as TOON format
    render toon: {
      users: @users.map do |user|
        {
          id: user.id,
          name: user.name,
          email: user.email,
          created_at: user.created_at
        }
      end
    }
  end

  def show
    @user = User.find(params[:id])
    render toon: {
      user: {
        id: @user.id,
        name: @user.name,
        email: @user.email,
        profile: {
          bio: @user.bio,
          avatar: @user.avatar_url
        }
      }
    }
  end

  def create
    # Parse TOON request body
    user_data = parse_toon_request
    
    @user = User.new(user_data)
    if @user.save
      render toon: { user: @user }, status: :created
    else
      render toon: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    @user = User.find(params[:id])
    user_data = parse_toon_request
    
    if @user.update(user_data)
      render toon: { user: @user }
    else
      render toon: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    render toon: { message: "User deleted successfully" }, status: :ok
  end

  private

  def set_toon_format
    # Set TOON as default format if not specified
    request.format = :toon if request.format == :html
  end
end

# Example: Support both TOON and JSON
class Api::ProductsController < ApplicationController
  def index
    @products = Product.all
    data = {
      products: @products.map { |p| { id: p.id, name: p.name, price: p.price } }
    }

    respond_to do |format|
      format.toon { render toon: data }
      format.json { render json: data }
    end
  end
end

