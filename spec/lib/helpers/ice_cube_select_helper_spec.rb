require "spec_helper"

class FromTester
  include IceCubeSelectHelper::FormOptionsHelper
end

describe IceCubeSelectHelper do
  describe "#recurring_options_for_select" do
    it "should use the correct options (basic)" do
      subject = FromTester.new
      expect(subject).to receive(:options_for_select).with(
        [
          ["- not recurring -", "null"],
          ["Set schedule...", "custom"]
        ], "null"
      )
      subject.recurring_options_for_select
    end

    it "should use the correct options (no defaults but custom rule)" do
      subject = FromTester.new
      expect(subject).to receive(:options_for_select).with(
        [
          ["Weekly", IceCube::Rule.weekly.to_hash.to_json],
          ["or", {disabled: true}],
          ["Change schedule...", "custom"]
        ], IceCube::Rule.weekly.to_hash.to_json
      )
      subject.recurring_options_for_select(IceCube::Rule.weekly, [])
    end

    it "should use the correct options (defaults with no rule)" do
      subject = FromTester.new
      expect(subject).to receive(:options_for_select).with(
        [
          ["Weekly", IceCube::Rule.weekly.to_hash.to_json],
          ["Monthly", IceCube::Rule.monthly.to_hash.to_json],
          ["or", {disabled: true}],
          ["Custom schedule...", "custom"]
        ], "null"
      )
      subject.recurring_options_for_select(nil, [IceCube::Rule.weekly, IceCube::Rule.monthly])
    end

    it "should use the correct options (non-recurring rule with defaults)" do
      subject = FromTester.new
      expect(subject).to receive(:options_for_select).with(
        [
          ["- not recurring -", "null"],
          ["different", 1],
          ["Weekly", IceCube::Rule.weekly.to_hash.to_json],
          ["or", {disabled: true}],
          ["Custom schedule...", "custom"]
        ], "1"
      )
      subject.recurring_options_for_select(1, [["different", 1], IceCube::Rule.weekly], allow_blank: true)
    end

    it "marks a current rule that is not among the defaults as custom" do
      subject = FromTester.new
      expect(subject).to receive(:options_for_select).with(
        [
          ["Weekly", IceCube::Rule.weekly.to_hash.to_json],
          ["Monthly on the 1st day of the month*", IceCube::Rule.monthly.day_of_month(1).to_hash.to_json, {"data-custom" => true}],
          ["or", {disabled: true}],
          ["New custom schedule...", "custom"]
        ], IceCube::Rule.monthly.day_of_month(1).to_hash.to_json
      )
      subject.recurring_options_for_select(IceCube::Rule.monthly.day_of_month(1), [IceCube::Rule.weekly])
    end

    # ice_cube describes a rule with no extra conditions using a frozen
    # string ("Daily"), which the custom marker must not try to modify.
    %w[hourly daily yearly].each do |frequency|
      it "marks a plain #{frequency} rule that is not among the defaults as custom" do
        rule = IceCube::Rule.public_send(frequency)
        subject = FromTester.new
        expect(subject).to receive(:options_for_select).with(
          [
            ["Weekly", IceCube::Rule.weekly.to_hash.to_json],
            ["#{frequency.capitalize}*", rule.to_hash.to_json, {"data-custom" => true}],
            ["or", {disabled: true}],
            ["New custom schedule...", "custom"]
          ], rule.to_hash.to_json
        )
        subject.recurring_options_for_select(rule, [IceCube::Rule.weekly])
      end
    end
  end
end
