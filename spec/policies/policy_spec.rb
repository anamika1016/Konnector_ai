require 'rails_helper'

RSpec.describe SchoolPolicy, type: :policy do
  let(:admin) { create(:user, :admin) }
  let(:school_admin) { create(:user, :school_admin) }
  let(:other_school_admin) { create(:user, :school_admin) }
  let(:school) { school_admin.school }

  it "permits admin to update any school" do
    expect(SchoolPolicy.new(admin, school).update?).to be true
  end

  it "permits school_admin to update their own school" do
    expect(SchoolPolicy.new(school_admin, school).update?).to be true
  end

  it "does not permit school_admin to update other schools" do
    expect(SchoolPolicy.new(other_school_admin, school).update?).to be false
  end

  it "permits admin to create school" do
    expect(SchoolPolicy.new(admin, School.new).create?).to be true
  end

  it "does not permit school_admin to create school" do
    expect(SchoolPolicy.new(school_admin, School.new).create?).to be false
  end
end

RSpec.describe EnrollmentPolicy, type: :policy do
  let(:school_admin) { create(:user, :school_admin) }
  let(:student) { create(:user, :student, school: school_admin.school) }
  let(:batch) { create(:batch, course: create(:course, school: school_admin.school)) }
  let(:enrollment) { create(:enrollment, user: student, batch: batch) }

  it "permits student to create enrollment request" do
    expect(EnrollmentPolicy.new(student, Enrollment.new).create?).to be true
  end

  it "does not permit school_admin to create enrollment request" do
    expect(EnrollmentPolicy.new(school_admin, Enrollment.new).create?).to be false
  end

  it "permits school_admin to approve enrollment" do
    expect(EnrollmentPolicy.new(school_admin, enrollment).update?).to be true
  end

  it "does not permit student to approve their own enrollment" do
    expect(EnrollmentPolicy.new(student, enrollment).update?).to be false
  end
end
