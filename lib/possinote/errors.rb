module Possinote
  module Errors
    class BaseError < StandardError
      attr_reader :code, :response
      
      def initialize(message = nil, code = nil, response = nil)
        super(message)
        @code = code
        @response = response
      end
    end
    
    class AuthenticationError < BaseError; end
    class PaymentRequiredError < BaseError; end
    class RateLimitError < BaseError; end
    class ValidationError < BaseError; end
    class APIError < BaseError; end
  end
end
