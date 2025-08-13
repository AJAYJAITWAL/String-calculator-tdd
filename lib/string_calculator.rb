class StringCalculator
  class NegativeNumbersError < StandardError; end

  def add(input)
    return 0 if input.to_s.empty?

    delim, nums = input.start_with?("//") ? custom_delimiter(input) : [/,|\n/, input]
    ints = nums.split(delim).map(&:to_i)
    negatives = ints.select(&:negative?)
    raise NegativeNumbersError, "negative numbers not allowed #{negatives.join(',')}" if negatives.any?
    ints.sum
  end

  private

  def custom_delimiter(str)
    header, rest = str.split("\n", 2)
    [Regexp.union(/,|\n/, /#{Regexp.escape(header[2..])}/), rest.to_s]
  end
end
