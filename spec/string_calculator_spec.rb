require "string_calculator"

RSpec.describe StringCalculator do
  subject { described_class.new }

  {
    "" => 0,
    nil => 0,
    "1" => 1,
    "42" => 42,
    "1,5" => 6,
    "10,20" => 30,
    "1,2,3,4" => 10,
    "5,5,5,5,5" => 25,
    "1\n2,3" => 6,
    "2,3\n4" => 9,
    "//;\n1;2;3" => 6,
    "//.\n1.2.3" => 6,
    "//|\n4|5|6" => 15
  }.each do |input, expected|
    it "returns #{expected} for #{input.inspect}" do
      expect(subject.add(input)).to eq(expected)
    end
  end

  {
    "1,-2,3" => "-2",
    "2,-4,-5" => "-4,-5"
  }.each do |input, negatives|
    it "raises error for #{input.inspect}" do
      expect {
        subject.add(input)
      }.to raise_error(StringCalculator::NegativeNumbersError, "negative numbers not allowed #{negatives}")
    end
  end
end
