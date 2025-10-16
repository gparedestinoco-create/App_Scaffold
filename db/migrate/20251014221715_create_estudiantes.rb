class CreateEstudiantes < ActiveRecord::Migration[7.1] 
  def change
    create_table :estudiantes do |t|
      t.string :nombres      # ¡Debe ser en PLURAL!
      t.string :apellidos    # ¡Este faltaba!
      t.string :carrera
      t.string :carnet       # ¡Este faltaba!
      t.date :fecha_de_nacimiento # ¡Este faltaba!
      t.integer :edad
      t.string :celular      # ¡Este faltaba!

      t.timestamps
    end
  end
end
