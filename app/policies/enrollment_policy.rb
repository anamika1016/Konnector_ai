class EnrollmentPolicy < ApplicationPolicy
  def create?
    user.student?
  end

  def update?
    # SchoolAdmin approves/denies
    user.school_admin? && user.school_id == record.batch.course.school_id
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.student?
        scope.where(user_id: user.id)
      elsif user.school_admin?
        scope.joins(batch: :course).where(courses: { school_id: user.school_id })
      else
        scope.none
      end
    end
  end
end
