# Modelo para Encanadores
class Plumber < ApplicationRecord
  has_many :services
  has_many :ratings

  validates :name, :email, :phone, presence: true
  validates :email, uniqueness: true
  validates :experience_years, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  # Calcular rating médio
  def average_rating
    ratings.average(:score).to_f.round(2)
  end

  # Verificar disponibilidade
  def available_today?
    services.where(date: Date.today, status: 'completed').count < max_daily_jobs
  end

  private

  def max_daily_jobs
    5 # Máximo de jobs por dia
  end
end
