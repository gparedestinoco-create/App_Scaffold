class Estudiante < ApplicationRecord
  # Valida que ningún campo esté vacío (todos son requeridos)
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_de_nacimiento, :edad, :celular, presence: true

  # Valida que el campo 'celular' solo admita números enteros
  validates :celular, numericality: { only_integer: true }

  # Valida que el campo 'edad' solo admita números enteros
  validates :edad, numericality: { only_integer: true }
end


