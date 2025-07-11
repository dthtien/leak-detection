class Test < ApplicationRecord
  belongs_to :room
  belongs_to :job

  # Test types for leak detection
  TEST_TYPES = {
    "moisture" => "Moisture Test",
    "salt" => "Salt Test",
    "nitrate" => "Nitrate Test",
    "temperature" => "Temperature Test",
    "ph" => "pH Test",
    "thermal" => "Thermal Imaging",
    "uv_dye" => "UV Dye Test",
    "pressure" => "Pressure Test",
    "visual" => "Visual Inspection",
    "leak" => "Leak Detection",
    "chlorine" => "Chlorine Test",
    "other" => "Other"
  }.freeze

  # Test results
  RESULTS = {
    "pass" => "Pass",
    "fail" => "Fail",
    "pending" => "Pending",
    "high" => "High",
    "low" => "Low",
    "normal" => "Normal",
    "critical" => "Critical"
  }.freeze

  # Removed serialize :readings

  validates :test_type, presence: true
  validates :result, presence: true

  def test_readings
    readings || {}
  end

  def add_reading(parameter, value, unit = nil)
    self.readings ||= {}
    self.readings[parameter] = {
      "value" => value,
      "unit" => unit,
      "timestamp" => Time.current
    }
  end

  # Smart template logic
  def requires_follow_up?
    return true if result == "fail" || result == "critical"
    return true if test_type == "salt" && readings&.dig("salt", "value").to_f > 50
    return true if test_type == "moisture" && readings&.dig("moisture", "value").to_f > 20
    false
  end

  def suggested_follow_up_tests
    case test_type
    when "salt"
      [ "moisture", "nitrate", "ph" ] if result == "high" || result == "fail"
    when "moisture"
      [ "thermal", "uv_dye" ] if result == "high" || result == "fail"
    when "uv_dye"
      [ "thermal", "pressure" ] if result == "fail"
    else
      []
    end
  end
end
