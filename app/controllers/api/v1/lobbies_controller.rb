module Api
  module V1
    class LobbiesController < ApplicationController
      before_action :set_lobby, only: %i[show update destroy members]

      def index
        render_json(Lobby.all)
      end

      def show
        render_json(@lobby)
      end

      def create
        lobby = Lobby.new(lobby_params)
        if lobby.save
          LobbyMembership.create(user_id: lobby.host_id, lobby_id: lobby.id)
          render_json(lobby, status: :created)
        else
          render_errors(lobby)
        end
      end

      def update
        if @lobby.update(lobby_params)
          render_json(@lobby)
        else
          render_errors(@lobby)
        end
      end

      def destroy
        host_id_param = params[:host_id] || (request.body.size > 0 && JSON.parse(request.body.read)["host_id"] rescue nil)
        if host_id_param && @lobby.host_id == host_id_param.to_i
          @lobby.destroy
          head :no_content
        end
      end

      def members
        render_json(@lobby.users)
      end

      private

      def set_lobby
        @lobby = find_resource(Lobby)
      end

      def lobby_params
        permitted_params(:lobby, :lobby_name, :host_id)
      end
    end
  end
end
