json.extract! photo, :id, :room_id, :test_id, :image, :annotation_json, :created_at, :updated_at
json.url photo_url(photo, format: :json)
