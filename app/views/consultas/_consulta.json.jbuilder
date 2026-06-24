json.extract! consultum, :id, :medico_id, :paciente_id, :data_consulta, :created_at, :updated_at
json.url consulta_url(consultum, format: :json)
