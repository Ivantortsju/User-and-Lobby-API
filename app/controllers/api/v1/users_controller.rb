module Api
  module V1
    class UsersController < ApplicationController
      before_action :set_user, only: %i[show update destroy lobbies hosted_lobbies]

      def index
        render_json(User.all)
      end

      def show
        render_json(@user)
      end

      def create
        user = User.new(user_params)
        if user.save
          render_json(user, status: :created)
        else
          render_errors(user)
        end
      end

      def update
        if @user.update(user_params)
          render_json(@user)
        else
          render_errors(@user)
        end
      end

      def destroy
        @user.destroy
        head :no_content
      end

      def lobbies
        render_json(@user.lobbies)
      end

      def hosted_lobbies
        render_json(@user.hosted_lobbies)
      end

      private

      def set_user
        @user = find_resource(User)
      end

      def user_params
        permitted_params(:user, :username, :email, :password)
      end
    end
  end
end
