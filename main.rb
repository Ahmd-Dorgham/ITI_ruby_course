def write_log(type, message)
  file = File.open("app.log", "a")
  time_now = Time.now.to_s
  file.puts(time_now + " -- " + type + " -- " + message)
  file.close
end

user1 = { "name" => "Ali", "balance" => 200 }
user2 = { "name" => "Peter", "balance" => 500 }
user3 = { "name" => "Manda", "balance" => 100 }

outside_user = { "name" => "Menna", "balance" => 400 }

bank_users = [user1, user2, user3]

transactions = [
  { "user" => user1, "amount" => -20 },
  { "user" => user1, "amount" => -30 },
  { "user" => user1, "amount" => -50 },
  { "user" => user1, "amount" => -100 },
  { "user" => user1, "amount" => -100 },
  { "user" => outside_user, "amount" => -100 }
]

for transaction in transactions
  current_user = transaction["user"]
  amount = transaction["amount"]
  
  is_in_bank = false
  for bank_user in bank_users
    if bank_user["name"] == current_user["name"]
      is_in_bank = true
    end
  end
  
  if is_in_bank == false
    error_message = current_user["name"] + " not exist in the bank!!"
    write_log("error", "User " + current_user["name"] + " transaction with value " + amount.to_s + " failed with message " + error_message)
    puts "Call endpoint for failure of User " + current_user["name"] + " transaction with value " + amount.to_s + " with reason " + error_message
    
    next 
  end
  
  new_balance = current_user["balance"] + amount
  
  if new_balance < 0
    error_message = "Not Enough Balance"
    write_log("error", "User " + current_user["name"] + " transaction with value " + amount.to_s + " failed with message " + error_message)
    puts "Call endpoint for failure of User " + current_user["name"] + " transaction with value " + amount.to_s + " with reason " + error_message
    
    next
  end
  
  current_user["balance"] = new_balance
  
  write_log("info", "User " + current_user["name"] + " transaction with value " + amount.to_s + " succeeded")
  
  if current_user["balance"] == 0
    write_log("warning", current_user["name"] + " has 0 balance")
  end
  
  puts "Call endpoint for success of User " + current_user["name"] + " transaction with value " + amount.to_s
  
end
