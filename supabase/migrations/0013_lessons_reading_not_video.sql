-- Lessons are reading-based, not video classes. Convert placeholder video lessons to text lessons
-- and show their key points as the lesson text. Lessons that really have a video are left alone.
update public.lessons
   set lesson_type = 'text',
       body = coalesce(body, transcript)
 where lesson_type = 'video'
   and video_url is null and video_path is null;

alter table public.lessons alter column lesson_type set default 'text';
