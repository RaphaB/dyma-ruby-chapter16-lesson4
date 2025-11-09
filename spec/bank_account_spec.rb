require_relative '../bank_account'

RSpec.describe BankAccount do
  let(:bank_account) { BankAccount.new }

  describe "#initialize" do
    subject { BankAccount.new }

    it "should initialize at 0" do
      expect(subject.money).to eq(0)
    end
  end

  describe "#deposit" do
    subject { bank_account.deposit(amount) }

    context "when amount is 0" do
      let(:amount) { 0 }

      it "returns true" do
        expect(subject).to eq(true)
      end

      it "does not change money" do
        expect { subject }.not_to change { bank_account.money }
      end
    end

    context "when amount is positive" do
      let(:amount) { 42 }

      it "returns true" do
        expect(subject).to eq(true)
      end

      it "changes money" do
        expect { subject }.to change { bank_account.money }.by(amount)
      end
    end

    context "when amount is negative" do
      let(:amount) { -42 }

      it "returns false" do
        expect(subject).to eq(false)
      end

      it "does not change money" do
        expect { subject }.not_to change { bank_account.money }
      end
    end
  end

  describe "#withdraw" do
    subject { bank_account.withdraw(amount) }

    before do
      bank_account.deposit(42)
    end

    context "when amount is 0" do
      let(:amount) { 0 }

      it { is_expected.to eq(0) }

      it "does not change money" do
        expect { subject }.not_to change { bank_account.money }
      end
    end

    context "when amount is negative" do
      let(:amount) { -21 }

      it { is_expected.to eq(0) }

      it "does not change money" do
        expect { subject }.not_to change { bank_account.money }
      end
    end

    context "when amount is greater than money" do
      let(:amount) { 84 }

      it { is_expected.to eq(0) }

      it "does not change money" do
        expect { subject }.not_to change { bank_account.money }
      end
    end

    context "when amount is less than money" do
      let(:amount) { 20 }

      it { is_expected.to eq(20) }

      it "changes money" do
        expect { subject }.to change { bank_account.money }.from(42).to(22)
      end
    end
  end

  describe "#money" do
    subject { bank_account.money }

    context "when nothing happened" do
      it { is_expected.to eq(0) }
    end

    context "when money has been added" do
      before do
        bank_account.deposit(42)
      end

      it { is_expected.to eq(42) }
    end
  end
end
