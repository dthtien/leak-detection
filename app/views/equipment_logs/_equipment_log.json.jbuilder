json.extract! equipment_log, :id, :job_id, :equipment_type, :reason, :used_at, :created_at, :updated_at
json.url equipment_log_url(equipment_log, format: :json)
