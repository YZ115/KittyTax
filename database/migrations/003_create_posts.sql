CREATE TABLE IF NOT EXISTS public.posts (
    post_id BIGINT NOT NULL UNIQUE PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT,
    media_count INT,
    created_by BIGINT REFERENCES public.users(user_id),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    last_modified_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE,
    like_count INT,
    comment_count INT
);