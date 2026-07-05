module Api
  module V1
    class OrganizationsController < ApplicationController
      def index
        render json: Organization.all
      end

      def show
        render json: Organization.find(params[:id])
      end
    end
  end
end
