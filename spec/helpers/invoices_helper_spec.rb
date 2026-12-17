require "rails_helper"

RSpec.describe InvoicesHelper, type: :helper do
  describe "#to_money" do
    {
      0 => "$0.00",
      1 => "$0.01",
      9 => "$0.09",
      99 => "$0.99",
      100 => "$1.00",
      999 => "$9.99",
      1000 => "$10.00",
      123456789 => "$1234567.89"
    }.each do |cents, expected|
      it "formats #{cents.inspect} as #{expected}" do
        expect(helper.to_money(cents)).to eq(expected)
      end
    end
  end
end

RSpec.describe InvoicesHelper, type: :helper do
  describe "#money" do
    it "uses the USD format by default" do
      expect(helper.money(12345)).to eq("$123.45")
    end

    it "uses the USD format when the currency is USD" do
      expect(helper.money(12345, "USD", 150.0)).to eq("$123.45")
    end

    it "formats JPY as whole yen with the sign after the amount and no commas" do
      expect(helper.money(100000, "JPY", 162.11)).to eq("162110¥")
    end

    it "has no thousands separators for large yen amounts" do
      expect(helper.money(10_000_000, "JPY", 150.0)).to eq("15000000¥")
    end

    it "falls back to USD when JPY is requested without a rate" do
      expect(helper.money(12345, "JPY", nil)).to eq("$123.45")
    end
  end
end
