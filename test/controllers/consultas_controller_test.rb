require "test_helper"

class ConsultasControllerTest < ActionDispatch::IntegrationTest
  setup do
    @consultum = consulta(:one)
    @user = users(:one)
    sign_in @user
  end

  test "should get index" do
    get consultas_url
    assert_response :success
  end

  test "should get new" do
    get new_consulta_url
    assert_response :success
  end

  test "should create consultum" do
    assert_difference("Consultum.count") do
      post consultas_url, params: { consultum: { data_consulta: @consultum.data_consulta, medico_id: @consultum.medico_id, paciente_id: @consultum.paciente_id } }
    end

    assert_redirected_to consulta_url(Consultum.last)
  end

  test "should show consultum" do
    get consulta_url(@consultum)
    assert_response :success
  end

  test "should get edit" do
    get edit_consulta_url(@consultum)
    assert_response :success
  end

  test "should update consultum" do
    patch consulta_url(@consultum), params: { consultum: { data_consulta: @consultum.data_consulta, medico_id: @consultum.medico_id, paciente_id: @consultum.paciente_id } }
    assert_redirected_to consulta_url(@consultum)
  end

  test "should destroy consultum" do
    assert_difference("Consultum.count", -1) do
      delete consulta_url(@consultum)
    end

    assert_redirected_to consultas_url
  end
end
