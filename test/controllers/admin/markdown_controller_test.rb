require "test_helper"

class Admin::MarkdownControllerTest < ActionDispatch::IntegrationTest
  setup { @admin = users(:admin) }

  test "requires authentication" do
    post admin_markdown_preview_path, params: { text: "# Hi" }, as: :json
    assert_redirected_to new_admin_session_path
  end

  test "renders markdown and strips unsafe HTML" do
    sign_in_as(@admin)

    post admin_markdown_preview_path,
      params: { text: "# Heading\n\n**bold** <script>alert(1)</script>\n\n[bad](javascript:alert(1))" },
      as: :json

    assert_response :success
    html = response.parsed_body["html"]
    assert_includes html, "<h1>Heading</h1>"
    assert_includes html, "<strong>bold</strong>"
    assert_not_includes html, "<script>"
    assert_not_includes html, "javascript:"
  end
end
