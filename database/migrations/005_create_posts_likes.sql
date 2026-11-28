create table public.posts_likes (
	user_id big int not null,
	post_id big int not null,
	created_at TIMESTAMPTZ not null default current_timestamp,
	
	primary key (user_id, post_id),
	foreign key (user_id) references public.users(user_id),
	foreign key (post_id) references public.posts(post_id)

);