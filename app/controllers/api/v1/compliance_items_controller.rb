module Api
  module V1
    class ComplianceItemsController < ApplicationController
      def index
        items = ComplianceItem.where(organization_id: params[:org_id])
        render json: items
      end

      def show
        render json: ComplianceItem.find(params[:id])
      end

      def update
        item = ComplianceItem.find(params[:id])
        if item.update(compliance_item_params)
          render json: item
        else
          render json: { errors: item.errors }, status: :unprocessable_entity
        end
      end

      private

      def compliance_item_params
        params.require(:compliance_item).permit(:completed)
      end
    end
  end
end
