module Possinote
  class Client
    include HTTParty
    
    base_uri 'https://notifyapi.possitech.net/api/v1'
    format :json
    
    attr_reader :api_key
    
    def initialize(api_key:)
      @api_key = api_key
      self.class.headers 'Authorization' => "Bearer #{api_key}"
      self.class.headers 'Content-Type' => 'application/json'
    end
    
    def sms
      @sms ||= SMS.new(self)
    end
    
    def email
      @email ||= Email.new(self)
    end
    
    def scheduling
      @scheduling ||= Scheduling.new(self)
    end
    
    def get(path, options = {})
      handle_response(self.class.get(path, options))
    end
    
    def post(path, options = {})
      handle_response(self.class.post(path, options))
    end
    
    def put(path, options = {})
      handle_response(self.class.put(path, options))
    end
    
    def delete(path, options = {})
      handle_response(self.class.delete(path, options))
    end
    
    private
    
    def handle_response(response)
      case response.code
      when 200, 201
        response.parsed_response
      when 401
        raise Possinote::AuthenticationError, "Invalid API key"
      when 402
        raise Possinote::PaymentRequiredError, response.parsed_response['error'] || "Payment required"
      when 429
        raise Possinote::RateLimitError, "Rate limit exceeded"
      when 400
        raise Possinote::ValidationError, response.parsed_response['error'] || "Bad request"
      else
        raise Possinote::APIError, "API request failed with status #{response.code}"
      end
    end
  end
end
