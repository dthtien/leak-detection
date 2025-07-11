class EquipmentLogsController < ApplicationController
  before_action :set_equipment_log, only: %i[ show edit update destroy ]

  # GET /equipment_logs or /equipment_logs.json
  def index
    @equipment_logs = EquipmentLog.all
  end

  # GET /equipment_logs/1 or /equipment_logs/1.json
  def show
  end

  # GET /equipment_logs/new
  def new
    @equipment_log = EquipmentLog.new
  end

  # GET /equipment_logs/1/edit
  def edit
  end

  # POST /equipment_logs or /equipment_logs.json
  def create
    @equipment_log = EquipmentLog.new(equipment_log_params)

    # Process sensor readings and add timestamps
    process_sensor_readings(@equipment_log)

    respond_to do |format|
      if @equipment_log.save
        format.html { redirect_to @equipment_log, notice: "Equipment log was successfully created." }
        format.json { render :show, status: :created, location: @equipment_log }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @equipment_log.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /equipment_logs/1 or /equipment_logs/1.json
  def update
    # Process sensor readings and add timestamps
    process_sensor_readings(@equipment_log)

    respond_to do |format|
      if @equipment_log.update(equipment_log_params)
        format.html { redirect_to @equipment_log, notice: "Equipment log was successfully updated." }
        format.json { render :show, status: :ok, location: @equipment_log }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @equipment_log.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /equipment_logs/1 or /equipment_logs/1.json
  def destroy
    @equipment_log.destroy!

    respond_to do |format|
      format.html { redirect_to equipment_logs_path, status: :see_other, notice: "Equipment log was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  # GET /equipment_logs/:id/sensor_data
  def sensor_data
    @equipment_log = EquipmentLog.find(params[:id])
    render json: {
      readings: @equipment_log.sensor_readings,
      equipment_type: @equipment_log.equipment_type,
      used_at: @equipment_log.used_at
    }
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_equipment_log
      @equipment_log = EquipmentLog.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def equipment_log_params
      params.require(:equipment_log).permit(
        :job_id,
        :equipment_type,
        :reason,
        :used_at,
        :duration_minutes,
        :notes,
        readings: {}
      )
    end

    # Process sensor readings and add timestamps
    def process_sensor_readings(equipment_log)
      return unless equipment_log.readings.present?

      equipment_log.readings.each do |sensor_type, reading_data|
        next unless reading_data.is_a?(Hash) && reading_data["value"].present?

        # Add timestamp if not present
        reading_data["timestamp"] ||= Time.current.iso8601

        # Add units if not present (based on sensor type)
        reading_data["unit"] ||= default_unit_for_sensor(sensor_type)
      end
    end

    # Default units for different sensor types
    def default_unit_for_sensor(sensor_type)
      case sensor_type.to_s
      when "moisture", "humidity"
        "%"
      when "temperature", "max_temp", "min_temp", "temp_diff"
        "°C"
      when "uv_intensity"
        "lux"
      when "pressure", "pressure_drop"
        "PSI"
      when "detection_range"
        "m"
      when "test_duration", "duration_minutes"
        "min"
      else
        nil
      end
    end
end
