module Api
  module V1
    class LobbyMembershipsController < ApplicationController
      def create
        membership = LobbyMembership.new(lobby_membership_params)
        if membership.save
          render_json(membership, status: :created)
        else
          render_errors(membership)
        end
      end

      def destroy
        LobbyMembership.find(params[:id]).destroy
        head :no_content
      end

      private

      def lobby_membership_params
        permitted_params(:lobby_membership, :user_id, :lobby_id)
      end
    end
  end
end
