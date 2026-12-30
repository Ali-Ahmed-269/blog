require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "a comment requires an existing post" do
    comment = Comment.new(post_id: -1, body: "Hello")
    assert_not comment.valid?
    assert comment.errors[:post].any?
  end
end
