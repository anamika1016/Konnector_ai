class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :school, optional: true
  has_many :enrollments, dependent: :destroy
  has_many :batches, through: :enrollments

  enum :role, { admin: 0, school_admin: 1, student: 2 }

  validates :name, presence: true
  validates :role, presence: true

  def school_admin?
    role == "school_admin"
  end

  def student?
    role == "student"
  end

  def admin?
    role == "admin"
  end
end
