module Api
  module V1
    class TrainingRecordsController < ApplicationController
      def index
        records = TrainingRecord.includes(user: :organization)
                                .where(users: { organization_id: params[:org_id] })
        render json: records.map { |r|
          {
            id: r.id,
            title: r.title,
            status: r.status,
            completed_at: r.completed_at,
            user_name: r.user.name,
            org_name: r.user.organization.name
          }
        }
      end

      def show
        render json: TrainingRecord.find(params[:id])
      end
    end
  end
end
