class BatchPolicy < ApplicationPolicy
  def create?
    return false unless user.school_admin?
    # For 'new' action, record.course may be nil
    record.course.nil? || user.school_id == record.course.school_id
  end

  def update?
    create?
  end

  def destroy?
    create?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.joins(:course).where(courses: { school_id: user.school_id })
    end
  end
end
