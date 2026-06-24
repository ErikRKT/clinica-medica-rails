puts "Limpando banco de dados..."
Consultum.destroy_all
Medico.destroy_all
Paciente.destroy_all
User.destroy_all

puts "Criando usuário administrador padrão..."
admin = User.create!(
  email: "admin@clinica.com.br",
  password: "password123",
  password_confirmation: "password123"
)
puts "Usuário admin criado: #{admin.email} / senha: password123"

puts "Criando médicos..."
medicos = [
  { nome: "Dr. João Silva", crm: "CRM-SP 123456", especialidade: "Cardiologia" },
  { nome: "Dra. Maria Souza", crm: "CRM-RJ 654321", especialidade: "Pediatria" },
  { nome: "Dr. Carlos Oliveira", crm: "CRM-MG 987654", especialidade: "Clínico Geral" }
].map { |m| Medico.create!(m) }
puts "Médicos criados!"

puts "Criando pacientes..."
pacientes = [
  { nome: "José Alencar", cpf: "123.456.789-01", data_nascimento: "1980-05-15" },
  { nome: "Ana Maria", cpf: "987.654.321-09", data_nascimento: "1992-10-20" },
  { nome: "Paulo Santos", cpf: "456.789.123-12", data_nascimento: "1975-03-08" },
  { nome: "Luiza Lima", cpf: "321.654.987-23", data_nascimento: "2000-12-01" },
  { nome: "Carlos Souza", cpf: "654.987.321-54", data_nascimento: "1988-08-30" }
].map { |p| Paciente.create!(p) }
puts "Pacientes criados!"

puts "Criando agendamentos de consulta..."
Consultum.create!(
  medico: medicos[0],
  paciente: pacientes[0],
  data_consulta: DateTime.now + 1.day
)
Consultum.create!(
  medico: medicos[1],
  paciente: pacientes[1],
  data_consulta: DateTime.now + 2.days
)
Consultum.create!(
  medico: medicos[2],
  paciente: pacientes[2],
  data_consulta: DateTime.now + 3.days
)
puts "Consultas agendadas!"
puts "Semeação de dados concluída com sucesso!"
