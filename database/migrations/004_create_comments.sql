CREATE TABLE IF NOT EXISTS public.comments (
    comment_id BIGINT NOT NULL UNIQUE PRIMARY KEY,
    parent_post_id BIGINT REFERENCES public.posts(post_id) NOT NULL,
    parent_comment_id BIGINT REFERENCES public.comments(comment_id),
    content TEXT NOT NULL,
    created_by BIGINT REFERENCES public.users(user_id),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    last_modified_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE,
    like_count INT,
    comment_count INT
);