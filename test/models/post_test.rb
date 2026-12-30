require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "multiple comments belong to the same post and are removed with it" do
    post = Post.create!(title: "Feedback", body: "What would help?")
    2.times { |i| post.comments.create!(body: "Idea #{i}") }
    assert_equal 2, post.reload.comments.count
    assert_equal post, post.comments.first.post
    assert_difference("Comment.count", -2) { post.destroy! }
  end
end
