module InvoicesHelper
  # Formats cents in the given currency. JPY uses the rate (yen per USD) and shows whole yen.
  def money(cents, currency = "USD", yen_rate = nil)
    return to_money(cents) unless currency == "JPY" && yen_rate

    "#{(cents * yen_rate / 100.0).round}¥"
  end

  def to_money(cents)
    if cents < 100
      "$0.#{cents.to_s.rjust(2, "0")}"
    else
      "$#{cents.to_s.insert(-3, ".")}"
    end
  end
end
