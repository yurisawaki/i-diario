require 'rest-client'
require 'json'

class QuadroAulaImporter
  API_URL = 'http://localhost:80/api/quadro-horarios'

  def self.import(escola_id: nil, serie_id: nil, professor_id: nil)
    params = {}
    params[:escola_id] = escola_id if escola_id
    params[:serie_id] = serie_id if serie_id
    params[:professor_id] = professor_id if professor_id

    begin
      response = RestClient.get(API_URL, { params: params })
      quadros = JSON.parse(response.body)

      quadros.each do |quadro|
        quadro_id = quadro['quadro_id']
        quadro['matriz'].each do |dia, horarios|
          horarios.each do |horario|
            QuadroAula.create!(
              quadro_id: quadro_id,
              dia_semana: dia.to_i,
              hora_inicial: horario['hora_inicial'],
              hora_final: horario['hora_final'],
              disciplina: horario['disciplina'],
              professor: horario['professor'],
              serie: horario['serie'],
              escola: horario['escola']
            )
          end
        end
      end
    rescue RestClient::ExceptionWithResponse => e
      puts "Erro na requisição: #{e.response}"
    rescue JSON::ParserError => e
      puts "Erro ao parsear JSON: #{e.message}"
    rescue StandardError => e
      puts "Erro inesperado: #{e.message}"
    end
  end
end
