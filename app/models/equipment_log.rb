class EquipmentLog < ApplicationRecord
  belongs_to :job
  belongs_to :user

  # Equipment types for leak detection
  EQUIPMENT_TYPES = {
    "moisture_meter" => "Moisture Meter",
    "thermal_camera" => "Thermal Camera",
    "uv_fluorescence" => "UV Fluorescence Detector",
    "pressure_gauge" => "Pressure Gauge",
    "leak_detector" => "Leak Detector",
    "camera" => "Camera",
    "other" => "Other"
  }.freeze

  validates :equipment_type, presence: true
  validates :reason, presence: true
  validates :used_at, presence: true

  # Removed serialize :readings

  def sensor_readings
    readings || {}
  end

  def add_reading(sensor_type, value, unit = nil)
    self.readings ||= {}
    self.readings[sensor_type] = {
      "value" => value,
      "unit" => unit,
      "timestamp" => Time.current.iso8601
    }
  end

  # Equipment-specific logic
  def requires_calibration?
    case equipment_type
    when "moisture_meter"
      # Check if moisture meter needs calibration based on usage
      used_at < 30.days.ago
    when "thermal_camera"
      # Thermal cameras typically need calibration every 6 months
      used_at < 6.months.ago
    when "pressure_gauge"
      # Pressure gauges need calibration every year
      used_at < 1.year.ago
    else
      false
    end
  end

  def equipment_efficiency_score
    return 0 unless duration_minutes.present? && readings.present?

    # Calculate efficiency based on readings quality and duration
    readings_count = readings.keys.count
    efficiency = (readings_count.to_f / duration_minutes) * 10
    [ efficiency, 100 ].min.round(1)
  end
end
