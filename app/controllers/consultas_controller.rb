class ConsultasController < ApplicationController
  before_action :authenticate_user!
  before_action :set_consultum, only: %i[ show edit update destroy ]

  # GET /consultas or /consultas.json
  def index
    @consulta = Consultum.order(data_consulta: :desc).page(params[:page])
  end

  # GET /consultas/1 or /consultas/1.json
  def show
  end

  # GET /consultas/new
  def new
    @consultum = Consultum.new
  end

  # GET /consultas/1/edit
  def edit
  end

  # POST /consultas or /consultas.json
  def create
    @consultum = Consultum.new(consultum_params)

    respond_to do |format|
      if @consultum.save
        format.html { redirect_to consulta_path(@consultum), notice: "Consulta marcada!" }
        format.json { render :show, status: :created, location: @consultum }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @consultum.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /consultas/1 or /consultas/1.json
  def update
    respond_to do |format|
      if @consultum.update(consultum_params)
        format.html { redirect_to consulta_path(@consultum), notice: "Consulta atualizada.", status: :see_other }
        format.json { render :show, status: :ok, location: @consultum }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @consultum.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /consultas/1 or /consultas/1.json
  def destroy
    @consultum.destroy!

    respond_to do |format|
      format.html { redirect_to consultas_path, notice: "Consulta removida do sistema.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_consultum
      @consultum = Consultum.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def consultum_params
      params.expect(consultum: [ :medico_id, :paciente_id, :data_consulta ])
    end
end
