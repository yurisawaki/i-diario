class Api::V2::QuadroAulasController < ApplicationController
  skip_before_action :authenticate_user!

  def index
    page = (params[:page] || 1).to_i
    per_page = (params[:per_page] || 10).to_i
    offset = (page - 1) * per_page

    query = QuadroAula.all

    query = query.where(escola: params[:escola]) if params[:escola].present?
    query = query.where(serie: params[:serie]) if params[:serie].present?
    query = query.where(professor: params[:professor]) if params[:professor].present?

    total_count = query.count
    aulas = query.offset(offset).limit(per_page)

    render json: {
      data: aulas,
      meta: {
        total: total_count,
        page: page,
        per_page: per_page,
        total_pages: (total_count / per_page.to_f).ceil
      }
    }
  end

  def import
    QuadroAula.delete_all # Limpa todos os registros

    imported_data = params[:_json] # O array JSON vem como "_json"

    imported_data.each do |quadro|
      quadro_id = quadro[:quadro_id] || quadro["quadro_id"]
      matriz = quadro[:matriz] || quadro["matriz"]

      matriz.each do |dia_semana_str, aulas|
        dia_semana = dia_semana_str.to_i

        aulas.each do |aula|
          QuadroAula.create!(
            quadro_id: quadro_id,
            dia_semana: dia_semana,
            hora_inicial: aula["hora_inicial"],
            hora_final: aula["hora_final"],
            disciplina: aula["disciplina"],
            professor: aula["professor"],
            serie: aula["serie"],
            escola: aula["escola"]
          )
        end
      end
    end

    render json: { status: 'Importado com sucesso' }
  rescue => e
    render json: { status: 400, error: e.message }, status: :bad_request
  end

end  # <-- ESSE AQUI FOI ADICIONADO
