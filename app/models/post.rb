class Post < ApplicationRecord
  belongs_to :user, optional: true
  before_update :prevent_edit_if_published
end
private

def prevent_edit_if_published
  if published_at.present?
    errors.add(:published, "can't be changed once the post is published")
    throw :abort
  end
end
