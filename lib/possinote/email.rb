module Possinote
  class Email
    def initialize(client)
      @client = client
    end
    
    # Send a single email
    def send(recipient:, subject:, content:, sender_name: nil)
      payload = {
        recipient: recipient,
        subject: subject,
        content: content
      }
      
      # Add sender_name only if provided
      payload[:sender_name] = sender_name if sender_name
      
      @client.post('/emails/send', body: payload.to_json)
    end
    
    # Send bulk email
    def send_bulk(subject:, content:, recipients:, sender_name: nil)
      payload = {
        subject: subject,
        content: content,
        recipients: recipients
      }
      
      # Add sender_name only if provided
      payload[:sender_name] = sender_name if sender_name
      
      @client.post('/emails/bulk', body: payload.to_json)
    end
    
    # Get email history
    def history(params = {})
      query_params = build_query_params(params)
      @client.get("/emails/history?#{query_params}")
    end
    
    private
    
    def build_query_params(params)
      params.map { |k, v| "#{k}=#{CGI.escape(v.to_s)}" }.join('&')
    end
  end
end
