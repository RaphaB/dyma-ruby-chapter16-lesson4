class BankAccount
  def initialize
    @money = 0
  end

  def deposit(amount)
    return false if amount < 0
    @money += amount
    true
  end

  def withdraw(amount)
    return 0 if amount < 0
    return 0 unless @money >= amount
    @money -= amount
    amount
  end

  def money
    @money
  end
end
