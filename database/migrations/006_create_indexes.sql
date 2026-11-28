create index index_post_likes_post_id
on public.post_likes(post_id);

create index index_posts_created_by
on public.posts(created_by);

create index index_comments_parents_post_id
on public.comments(parent_post_id)

create index index_comments_parent_comment_id
on public.comments(parent_comment_id);

create index index_comments_parent_comment_id
on public.comments(parent_comment_id);

create index index_comments_created_by
on public.comments(created_by);