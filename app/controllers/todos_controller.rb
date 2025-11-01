class TodosController < ApplicationController
  # Skip CSRF token verification for API endpoints
  skip_before_action :verify_authenticity_token, only: [:create, :destroy]

  def index
    @todos = Todo.all.order(created_at: :desc)
  end

  def create
    @todo = Todo.new(todo_params)
    
    if @todo.save
      render json: { id: @todo.id, title: @todo.title, completed: @todo.completed, created_at: @todo.created_at }, status: :created
    else
      render json: { errors: @todo.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @todo = Todo.find_by(id: params[:id])
    
    if @todo&.destroy
      render json: { message: "Todo deleted successfully" }, status: :ok
    else
      render json: { error: "Todo not found" }, status: :not_found
    end
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end
