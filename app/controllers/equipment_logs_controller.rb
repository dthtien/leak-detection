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

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_equipment_log
      @equipment_log = EquipmentLog.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def equipment_log_params
      params.expect(equipment_log: [ :job_id, :equipment_type, :reason, :used_at ])
    end
end
