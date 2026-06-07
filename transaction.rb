class Transaction
attr_reader :user
attr_reader :value

def initialize(user, value)
@user = user
@value = value
end

def to_s
"User #{@user.name} transaction with value #{@value}"
end
end
