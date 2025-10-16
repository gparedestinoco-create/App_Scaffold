class EstudiantesController < ApplicationController
  before_action :set_estudiante, only: %i[ show edit update destroy ]

  def index
    @estudiantes = Estudiante.all
  end

  def show
  end

  def new
    @estudiante = Estudiante.new
  end

  def edit
  end

  def create
    @estudiante = Estudiante.new(estudiante_params)

    respond_to do |format|
      if @estudiante.save
        format.html { redirect_to @estudiante, notice: "Estudiante was successfully created." }
        format.json { render :show, status: :created, location: @estudiante }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @estudiante.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @estudiante.update(estudiante_params)
        format.html { redirect_to @estudiante, notice: "Estudiante was successfully updated." }
        format.json { render :show, status: :ok, location: @estudiante }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @estudiante.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @estudiante.destroy!

    respond_to do |format|
      format.html { redirect_to estudiantes_url, notice: "Estudiante was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    def set_estudiante
      @estudiante = Estudiante.find(params[:id])
    end

    def estudiante_params
      params.require(:estudiante).permit(:nombres, :apellidos, :carrera, :carnet, :fecha_de_nacimiento, :edad, :celular)
    end
end
