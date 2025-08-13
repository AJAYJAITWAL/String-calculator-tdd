# String Calculator — TDD Kata (Ruby + RSpec)

A minimal, test-driven implementation of the classic **String Calculator** kata using **plain Ruby** and **RSpec**.

## Requirements Implemented

- `add(string)` returns the sum of numbers in a string.
- Empty input returns `0`.
- Supports comma and newline delimiters.
- Supports custom delimiter header: `"//;\n1;2"` → `3`.
- Supports custom delimiter with multiple characters: "//[***]\n1***2***3" → 6
- Supports multiple custom delimiters: "//[*][%]\n1*2%3" → 6
- Negative numbers raise `StringCalculator::NegativeNumbersError` with message `"negative numbers not allowed <list>"`.

## Project Structure

├── lib/

│ └── string_calculator.rb

├── spec/

│ ├── string_calculator_spec.rb

│ └── spec_helper.rb

├── .rspec

├── Gemfile

└── README.md


## 🛠 Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/string_calculator_tdd.git
   
   cd string_calculator_tdd

   ```

2. **Install dependencies**

   ```bash
   bundle install
   
   ```
3. **Run tests**

   ```bash
    bundle exec rspec --format documentation
   ```


## Screenshot

<img width="1800" height="451" alt="image" src="https://github.com/user-attachments/assets/2c153aeb-6860-460f-8b05-5f246ccb3e06" />
