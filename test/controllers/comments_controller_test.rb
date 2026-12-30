require 'test_helper'

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @comment = comments(:one)
  end

  test "should get index" do
    get comments_path
    assert_response :success
    assert_not_nil assigns(:comments)
  end

  test "should get new" do
    get new_comment_path
    assert_response :success
  end

  test "should create comment" do
    assert_difference('Comment.count') do
      post comments_path, comment: { body: @comment.body, post_id: @comment.post_id }
    end

    assert_redirected_to comment_path(assigns(:comment))
  end

  test "should show comment" do
    get comment_path(@comment)
    assert_response :success
  end

  test "should get edit" do
    get edit_comment_path(@comment)
    assert_response :success
  end

  test "should update comment" do
    patch comment_path(@comment), comment: { body: @comment.body, post_id: @comment.post_id }
    assert_redirected_to comment_path(assigns(:comment))
  end

  test "should destroy comment" do
    assert_difference('Comment.count', -1) do
      delete comment_path(@comment)
    end

    assert_redirected_to comments_path
  end
end
