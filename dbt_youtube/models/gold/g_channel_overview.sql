{{ config(materialized='table' ,
    tags=['gold']) }}

with ch as (
  select
    channel_id
    , title        as "CHANNEL_TITLE"
    , customurl    as "CHANNEL_CUSTOM_URL"
    , published_at as "CHANNEL_PUBLISHED_AT"
    , country
    , subscriber_count
    , view_count   as "CHANNEL_VIEW_COUNT"
    , video_count  as "CHANNEL_VIDEO_COUNT"
    , channel_thumbnail_url 
  from {{ ref('stg_channels') }}
),
v as (
  -- 1 dòng/video để tính Avg Length, Avg Rate
  select
    video_id
    , max(duration_seconds) as duration_seconds
    , max(view_count)       as view_count
    , max(like_count)       as like_count
    , max(comment_count)    as comment_count
  from {{ ref('stg_videos') }}
  group by video_id
)
select
  ch.*,
  avg(v.duration_seconds)                             as avg_video_length_sec,
  avg(v.like_count / nullif(v.view_count, 0))         as avg_like_per_view,
  avg(v.comment_count / nullif(v.view_count, 0))      as avg_comment_per_view
from ch
left join v on 1=1 -- cross join để lấy avg trên toàn bộ video
group by
  ch.channel_id,
  ch."CHANNEL_TITLE",
  ch."CHANNEL_CUSTOM_URL",
  ch."CHANNEL_PUBLISHED_AT",
  ch.country,
  ch.subscriber_count,
  ch."CHANNEL_VIEW_COUNT",
  ch."CHANNEL_VIDEO_COUNT",
  ch.channel_thumbnail_url

  