# Modelo para Serviços de Encanamento
class Service < ApplicationRecord
  belongs_to :plumber
  belongs_to :client
  has_many :ratings

  enum status: { pending: 0, confirmed: 1, in_progress: 2, completed: 3, cancelled: 4 }

  validates :title, :description, :location, :date, presence: true
  validates :estimated_price, numericality: { greater_than: 0 }

  scope :today, -> { where(date: Date.today) }
  scope :pending, -> { where(status: :pending) }
  scope :completed, -> { where(status: :completed) }

  # Confirmar serviço
  def confirm!
    update(status: :confirmed, confirmed_at: Time.current)
  end

  # Marcar como concluído
  def complete!
    update(status: :completed, completed_at: Time.current)
  end

  # Calcular duração real
  def duration_hours
    return nil unless completed_at && started_at
    ((completed_at - started_at) / 3600).round(2)
  end
end
