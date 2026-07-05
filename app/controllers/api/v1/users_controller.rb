module Api
  module V1
    class UsersController < ApplicationController
      def index
        users = User.where(organization_id: params[:org_id])
        render json: users
      end

      def show
        render json: User.find(params[:id])
      end
    end
  end
end
