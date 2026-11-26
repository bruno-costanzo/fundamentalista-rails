# frozen_string_literal: true

# The host application's own base controller, which the engine inherits from.
class GatedController < ActionController::Base
  before_action { head :forbidden if request.headers['X-Deny'] }
end
