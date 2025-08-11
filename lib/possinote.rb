require 'httparty'
require 'json'
require_relative 'possinote/client'
require_relative 'possinote/sms'
require_relative 'possinote/email'
require_relative 'possinote/scheduling'
require_relative 'possinote/errors'

module Possinote
  VERSION = '1.0.0'
  
  class Error < StandardError; end
  class AuthenticationError < Error; end
  class PaymentRequiredError < Error; end
  class RateLimitError < Error; end
  class ValidationError < Error; end
  class APIError < Error; end
end
