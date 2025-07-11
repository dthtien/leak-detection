class Photo < ApplicationRecord
  belongs_to :test
  has_one_attached :image

  # Photo types for leak detection
  PHOTO_TYPES = {
    "before" => "Before",
    "after" => "After",
    "damage" => "Damage",
    "repair" => "Repair",
    "leak" => "Leak",
    "equipment" => "Equipment",
    "general" => "General"
  }.freeze

  validates :photo_type, presence: true
  validates :description, presence: true

  # Store photo metadata as JSON
  serialize :metadata, coder: JSON

  def photo_metadata
    metadata || {}
  end

  def add_metadata(key, value)
    self.metadata ||= {}
    self.metadata[key] = value
  end

  # Photo analysis and correlation
  def correlate_with_tests
    # Find tests in the same room around the same time
    test.room.tests.where(
      "tested_at BETWEEN ? AND ?",
      test.tested_at - 1.hour,
      test.tested_at + 1.hour
    ).where.not(id: test.id)
  end

  def has_leak_indicators?
    return false unless metadata.present?

    # Check for leak indicators in metadata
    indicators = metadata["leak_indicators"] || []
    indicators.any? { |indicator| indicator["confidence"] > 0.7 }
  end

  def suggested_annotations
    case photo_type
    when "damage"
      [ "water_stain", "mold", "crack", "discoloration" ]
    when "leak"
      [ "water_drop", "moisture", "damp_area", "pipe_joint" ]
    when "equipment"
      [ "sensor_reading", "calibration", "setup" ]
    else
      []
    end
  end
end
