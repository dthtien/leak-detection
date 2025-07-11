json.extract! client, :id, :name, :contact_info, :created_at, :updated_at
json.url client_url(client, format: :json)
