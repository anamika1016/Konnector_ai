class CoursePolicy < ApplicationPolicy
  def create?
    user.school_admin? && user.school_id == record.school_id
  end

  def update?
    create?
  end

  def destroy?
    create?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.where(school_id: user.school_id)
    end
  end
end
