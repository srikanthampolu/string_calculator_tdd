require 'rails_helper'

RSpec.describe StringCalculator do
  describe '.add' do
    it 'returns 0 for empty string for srikanth with zero values' do
      expect(described_class.add("")).to eq(0)
    end

    it 'returns a number if only one number is provided' do
      expect(described_class.add("1")).to eq(1)
    end

    it 'returns sum for two numbers' do
      expect(described_class.add("1,2")).to eq(3)
    end

    it 'returns sum for multiple numbers' do
      expect(described_class.add("1,2,3")).to eq(6)
    end

    it 'supports new lines between numbers' do
      expect(described_class.add("1\n2,3")).to eq(6)
    end

    it 'supports custom delimiter' do
      expect(described_class.add("//;\n1;2")).to eq(3)
    end

    # it 'supports custom delimiter' do
    #   expect(described_class.add("-1,-2,-3")).to eq(3)
    # end
# output i run for nagative values kindly find the output for below as your refernce
#     output :   1) StringCalculator.add supports custom delimiter
#      Failure/Error: raise ArgumentError, "Negative numbers not allowed: #{negatives.join(', ')}"

#      ArgumentError:
#        Negative numbers not allowed: -1, -2, -3
#      # ./app/services/string_calculator.rb:16:in `add'
#      # ./spec/services/string_calculator_spec.rb:30:in `block (3 levels) in <top (required)>'

# Finished in 0.01933 seconds (files took 0.28202 seconds to load)
# 8 examples, 1 failure

# Failed examples:


    it 'raises error on negative numbers with list in string' do
      expect {
        described_class.add("1,-2,-3")
      }.to raise_error(ArgumentError, "Negative numbers not allowed: -2, -3")
    end
  end
end
