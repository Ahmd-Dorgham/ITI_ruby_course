class User
  attr_accessor :name, :balance

  def initialize(name, balance)
    @name = name
    @balance = balance
  end
end

class Transaction
  attr_accessor :user, :amount

  def initialize(user, amount)
    @user = user
    @amount = amount
  end
end

class Bank
  def initialize(users)
    @users = users
  end

  def process_transactions(transactions)
    transactions.each do |transaction|
      user = transaction.user
      amount = transaction.amount
      
      if @users.include?(user) == false
        write_log("error", "User #{user.name} transaction with value #{amount} failed with message #{user.name} not exist in the bank!!")
        puts "Call endpoint for failure of User #{user.name} transaction with value #{amount} with reason #{user.name} not exist in the bank!!"
      else
        new_balance = user.balance + amount
        
        if new_balance < 0
          write_log("error", "User #{user.name} transaction with value #{amount} failed with message Not Enough Balance")
          puts "Call endpoint for failure of User #{user.name} transaction with value #{amount} with reason Not Enough Balance"
        else
          user.balance = new_balance
          write_log("info", "User #{user.name} transaction with value #{amount} succeeded")
          
          if user.balance == 0
            write_log("warning", "#{user.name} has 0 balance")
          end
          
          puts "Call endpoint for success of User #{user.name} transaction with value #{amount}"
        end
      end
    end
  end

  def write_log(type, msg)
    file = File.open("app.log", "a")
    file.puts("#{Time.now} -- #{type} -- #{msg}")
    file.close
  end
end

users = [
  User.new("Ali", 200),
  User.new("Peter", 500),
  User.new("Manda", 100)
]

out_side_bank_users = [
  User.new("Menna", 400)
]

transactions = [
  Transaction.new(users[0], -20),
  Transaction.new(users[0], -30),
  Transaction.new(users[0], -50),
  Transaction.new(users[0], -100),
  Transaction.new(users[0], -100),
  Transaction.new(out_side_bank_users[0], -100)
]

my_bank = Bank.new(users)
my_bank.process_transactions(transactions)
