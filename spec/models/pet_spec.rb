require "rails_helper"

RSpec.describe Pet, type: :model do
  describe "fosterable" do
    it "defaults to true" do
      pet = build(:pet)
      expect(pet.fosterable).to be true
    end

    it "can be set to false by an admin" do
      pet = build(:pet, fosterable: false)
      expect(pet.fosterable).to be false
    end

    describe ".fosterable" do
      it "returns only fosterable pets" do
        fosterable = create(:pet)
        non_fosterable = create(:pet, fosterable: false)

        expect(Pet.fosterable).to include(fosterable)
        expect(Pet.fosterable).not_to include(non_fosterable)
      end
    end
  end

  describe "associations" do
    it { should have_many(:placements).dependent(:destroy) }
    it { should have_many(:parents).through(:placements) }

    it "destroys associated placements when destroyed" do
      pet = create(:pet)
      create(:placement, pet: pet)
      expect { pet.destroy }.to change(Placement, :count).by(-1)
    end
  end

  describe "validations" do
    it { should validate_presence_of :name }
    it { should validate_presence_of :color }
    it { should validate_presence_of :description }

    it {
      should define_enum_for(:size)
        .with_values(%i[small medium large])
        .validating(allowing_nil: true)
    }
    it {
      should define_enum_for(:species)
        .with_values(%i[dog cat other])
        .validating(allowing_nil: true)
    }
    it {
      should define_enum_for(:status)
        .with_values(%i[available adopted urgent pending])
        .validating(allowing_nil: true)
    }
    it {
      should define_enum_for(:sex)
        .with_values(%i[female male])
        .validating
    }
  end
end
