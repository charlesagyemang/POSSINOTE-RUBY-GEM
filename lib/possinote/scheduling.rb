module Possinote
  class Scheduling
    def initialize(client)
      @client = client
    end
    
    # Schedule a single email
    def schedule_email(recipient:, subject:, content:, scheduled_at:, sender_name: nil)
      payload = {
        scheduled_email: {
          recipient: recipient,
          subject: subject,
          content: content,
          scheduled_at: scheduled_at,
          sender_name: sender_name
        }
      }
      
      @client.post('/emails/schedule', body: payload.to_json)
    end
    
    # Schedule bulk emails
    def schedule_bulk_emails(subject:, content:, recipients:, scheduled_at:, sender_name: nil)
      payload = {
        bulk_scheduled_email: {
          subject: subject,
          content: content,
          recipients: recipients,
          scheduled_at: scheduled_at,
          sender_name: sender_name
        }
      }
      
      @client.post('/emails/schedule-bulk', body: payload.to_json)
    end
    
    # Schedule multiple individual emails
    def schedule_multiple_emails(emails:)
      payload = {
        emails: emails
      }
      
      @client.post('/emails/schedule-bulk-individual', body: payload.to_json)
    end
    
    # Get scheduled emails
    def scheduled_emails(params = {})
      query_params = build_query_params(params)
      @client.get("/emails/scheduled?#{query_params}")
    end
    
    # Cancel scheduled email
    def cancel_scheduled_email(id)
      @client.delete("/emails/scheduled/#{id}")
    end
    
    private
    
    def build_query_params(params)
      params.map { |k, v| "#{k}=#{CGI.escape(v.to_s)}" }.join('&')
    end
  end
end
