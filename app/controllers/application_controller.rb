class ApplicationController < ActionController::API
  private

  def find_resource(klass, param_key = :id)
    klass.find(params[param_key])
  end

  def permitted_params(resource_sym, *fields)
    params.require(resource_sym).permit(*fields)
  end

  def render_json(resource, status: :ok)
    render json: resource, status: status
  end

  def render_errors(resource)
    render json: resource.errors, status: :unprocessable_entity
  end
end
