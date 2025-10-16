Rails.application.routes.draw do
  # 1. Sólo debe existir la ruta para el nuevo recurso (Estudiantes)
  resources :estudiantes

  # 2. Configura el index de estudiantes como la página principal
  root "estudiantes#index"

  # Eliminar: resources :buys
end
