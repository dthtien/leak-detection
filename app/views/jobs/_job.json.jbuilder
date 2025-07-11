json.extract! job, :id, :client_id, :user_id, :address, :status, :created_at, :updated_at
json.url job_url(job, format: :json)
