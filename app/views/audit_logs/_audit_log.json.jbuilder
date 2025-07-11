json.extract! audit_log, :id, :auditable_id, :auditable_type, :user_id, :action, :created_at, :updated_at
json.url audit_log_url(audit_log, format: :json)
