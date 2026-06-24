class PagesController < ApplicationController
  before_action :authenticate_user!

  def dashboard
    @total_pacientes = Paciente.count
    @total_medicos = Medico.count
    @total_consultas = Consultum.count
  end
end
