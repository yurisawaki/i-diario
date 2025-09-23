class CreateQuadroAulas < ActiveRecord::Migration[5.0]
  def change
    create_table :quadro_aulas do |t|
      t.integer :quadro_id
      t.integer :dia_semana
      t.string :hora_inicial
      t.string :hora_final
      t.string :disciplina
      t.string :professor
      t.string :serie
      t.string :escola

      t.timestamps
    end
  end
end
