# Clínica Médica Rails

Este é o repositório de um sistema de gerenciamento de **Clínica Médica** desenvolvido em Ruby on Rails 8. O sistema permite o cadastro e controle de Médicos, Pacientes e o agendamento de Consultas.

---

## 🚀 Como Iniciar o Projeto

Siga os passos abaixo para configurar e rodar o projeto em seu ambiente de desenvolvimento.

### 📋 Pré-requisitos
Certifique-se de ter instalado em sua máquina:
- **Ruby:** `3.4.5` (conforme definido em `.ruby-version`)
- **Bundler:** `>= 2.6.9`
- **Banco de Dados:** MySQL/MariaDB rodando localmente
- **Sass compiler:** O projeto utiliza a gem `dartsass-rails` para compilação do CSS.

### 🔧 Instalação e Configuração

1. **Instalar Dependências:**
   Instale todas as gems necessárias com:
   ```bash
   bundle install
   ```

2. **Configuração das Credenciais do Rails:**
   As credenciais originais não continham a chave mestra (`master.key`) necessária no ambiente local. Geramos um novo par de chaves e credenciais para o desenvolvimento local. A chave mestra local gerada em `config/master.key` está configurada e ignorada pelo Git para segurança.

3. **Configuração de Variáveis de Ambiente do Banco de Dados:**
   A configuração em `config/database.yml` está preparada para usar o MySQL local com a senha definida no seu terminal. Certifique-se de definir a variável de ambiente `DB_PASSWORD` antes de rodar o Rails (no seu computador a senha padrão é `9983`).
   
   - **No PowerShell:**
     ```powershell
     $env:DB_PASSWORD="9983"
     ```
   - **No Linux/macOS:**
     ```bash
     export DB_PASSWORD="9983"
     ```

4. **Preparação do Banco de Dados:**
   Crie os bancos de dados de desenvolvimento/teste e execute as migrações:
   ```bash
   bin/rails db:prepare
   ```

5. **Preparar Banco de Dados de Teste:**
   ```powershell
   $env:RAILS_ENV="test"
   $env:DB_PASSWORD="9983"
   bin/rails db:migrate
   ```

---

## 💻 Executando a Aplicação

1. **Iniciar o Servidor de Desenvolvimento:**
   Execute o comando abaixo para iniciar o servidor Rails localmente:
   ```bash
   bin/rails server
   ```
2. **Acessar o Sistema:**
   Abra o seu navegador e acesse: [http://localhost:3000](http://localhost:3000)

---

## 🧪 Rodando os Testes

O projeto conta com uma suíte de testes unitários e de integração configurada. Para executar todos os testes, rode:

- **No Windows (PowerShell):**
  ```powershell
  $env:RAILS_ENV="test"
  $env:DB_PASSWORD="9983"
  bundle exec ruby bin/rails test
  ```

---

## 🛠️ Tecnologias Utilizadas
- **Ruby on Rails 8.0.0**
- **Bootstrap 5.3** (estilização integrada com Sass via `dartsass-rails`)
- **Devise** (gerenciamento de autenticação de usuários)
- **Prawn** (gerador de relatórios em PDF para médicos)
- **Kaminari** (paginação de listas de pacientes)
- **CSV** (mecanismo de exportação de dados de pacientes)
- **MySQL2** (adaptador de banco de dados relacional)
