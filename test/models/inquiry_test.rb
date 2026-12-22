require "test_helper"

class InquiryTest < ActiveSupport::TestCase

  test "valid basic request" do
    item = Inquiry.new(kind: "contact", adult_name: "Test Adult", email: "test@example.invalid")
    assert item.valid?
  end

  test "rejects invalid email and type" do
    item = Inquiry.new(kind: "unknown", adult_name: "", email: "invalid")
    assert_not item.valid?
  end
  
  test "tour requires date" do
    item = Inquiry.new(kind: "tour", adult_name: "Test Adult", email: "test@example.invalid")
    assert_not item.valid?
    item.preferred_date = Date.current + 1
    assert item.valid?
  end
end
