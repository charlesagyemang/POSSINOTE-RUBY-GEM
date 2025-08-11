module Possinote
  class SMS
    def initialize(client)
      @client = client
    end
    
    # Send a single SMS
    def send(to:, message:, sender_id:)
      payload = {
        sms: {
          to: to,
          message: message,
          sender_id: sender_id
        }
      }
      
      @client.post('/sms/send', body: payload.to_json)
    end
    
    # Send bulk SMS
    def send_bulk(sender_id:, messages:)
      payload = {
        bulk_sms: {
          sender_id: sender_id,
          messages: messages
        }
      }
      
      @client.post('/sms/bulk', body: payload.to_json)
    end
    
    # Schedule a single SMS
    def schedule(recipient:, message:, sender_id:, scheduled_at:)
      payload = {
        scheduled_sms: {
          recipient: recipient,
          message: message,
          sender_id: sender_id,
          scheduled_at: scheduled_at
        }
      }
      
      @client.post('/sms/schedule', body: payload.to_json)
    end
    
    # Schedule bulk SMS
    def schedule_bulk(sender_id:, messages:, scheduled_at:)
      payload = {
        bulk_scheduled_sms: {
          sender_id: sender_id,
          messages: messages,
          scheduled_at: scheduled_at
        }
      }
      
      @client.post('/sms/schedule-bulk', body: payload.to_json)
    end
    
    # Get SMS history
    def history(params = {})
      query_params = build_query_params(params)
      @client.get("/sms/history?#{query_params}")
    end
    
    # Get scheduled SMS
    def scheduled(params = {})
      query_params = build_query_params(params)
      @client.get("/sms/scheduled?#{query_params}")
    end
    
    # Cancel scheduled SMS
    def cancel_scheduled(id)
      @client.delete("/sms/scheduled/#{id}")
    end
    
    private
    
    def build_query_params(params)
      params.map { |k, v| "#{k}=#{CGI.escape(v.to_s)}" }.join('&')
    end
  end
end
