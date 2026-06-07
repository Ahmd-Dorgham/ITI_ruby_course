class User
attr_reader :name
attr_reader :balance

def initialize(name, balance)
@name = name
@balance = balance
end

def change_balance(value)
  new_balance = @balance + value

  raise "Not enough balance" if new_balance < 0

  @balance = new_balance
end
end
