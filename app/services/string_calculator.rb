class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    if numbers.start_with?('//')
      header, numbers = numbers.split("\n", 2)
      delimiter = header[2..]
    end

    numbers = numbers.gsub("\n", delimiter)
    parts = numbers.split(delimiter).map(&:to_i)

    negatives = parts.select { |n| n < 0 }
    if negatives.any?
      raise ArgumentError, "Negative numbers not allowed: #{negatives.join(', ')}"
    end

    parts.sum
  end
end
