require "test_helper"

class WebsiteTest < ActionDispatch::IntegrationTest

  test "public pages render" do
    paths = %w[/ /about /admissions /academics /elementary-school /middle-school /high-school /child-programs /islamic-studies /arabic-language /student-life /summer-programs /academic-calendar /news-events /family-portal /careers /contact /apply /schedule-tour /request-info /donate]
    paths.each do |path|
      get path
      assert_response :success, path
    end
  end

  test "a valid enquiry is saved without accepting admin status" do
    assert_difference("Inquiry.count", 1) do
      post inquiries_path, params: { inquiry: { kind: "admission", adult_name: "Test Adult", email: "test@example.invalid", status: "closed" } }
    end
    assert_redirected_to root_path
    assert_equal "new", Inquiry.last.status
  end

  test "invalid inquiry is rejected" do
    assert_no_difference("Inquiry.count") do
      post inquiries_path, params: { inquiry: { kind: "contact", adult_name: "", email: "bad" } }
    end
    assert_response :unprocessable_entity
  end

  test "admin routes require login" do
    get admin_inquiries_path
    assert_redirected_to admin_login_path
    get admin_announcements_path
    assert_redirected_to admin_login_path
  end

  test "authorized admin can change enquiry status and publish event" do
    admin = AdminUser.create!(email: "admin@example.invalid", password: "local-test-password")
    item = Inquiry.create!(kind: "contact", adult_name: "Test Adult", email: "parent@example.invalid")
    post admin_login_path, params: { email: admin.email, password: "local-test-password" }
    assert_redirected_to admin_root_path
    patch admin_inquiry_path(item), params: { inquiry: { status: "reviewing", email: "not-allowed@example.invalid" } }
    assert_equal "reviewing", item.reload.status
    assert_equal "parent@example.invalid", item.email
    post admin_announcements_path, params: { announcement: { kind: "event", title: "Test event", body: "Test content", event_date: Date.current + 7, published: true } }
    assert_redirected_to admin_announcements_path
    get academic_calendar_path
    assert_response :success
    assert_select "h3", "Test event"
    delete admin_logout_path
    get admin_inquiries_path
    assert_redirected_to admin_login_path
  end
  
  test "draft announcement is not public" do
    Announcement.create!(kind: "news", title: "Private draft", body: "Not public", published: false)
    get news_events_path
    assert_response :success
    assert_select "h3", text: "Private draft", count: 0
  end
end
