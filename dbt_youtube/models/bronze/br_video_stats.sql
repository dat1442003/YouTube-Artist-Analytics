{{ config(materialized='view' ,
    tags=['bronze']) }}


with base as (
  select
    video_id,
    video_title,
    video_desc,
    nullif(video_published_at, '')::timestamptz   as video_published_at,
    duration_iso8601,
    case when view_count::text ~ '^[0-9]+$' then view_count::bigint else null end         as view_count,
    case when like_count::text ~ '^[0-9]+$' then like_count::bigint else null end         as like_count,
    case when comment_count::text ~ '^[0-9]+$' then comment_count::bigint else null end   as comment_count,
    nullif(live_actual_start, '')::timestamptz   as live_actual_start,
    nullif(live_actual_end, '')::timestamptz     as live_actual_end,
    nullif(live_scheduled_start, '')::timestamptz as live_scheduled_start
  from {{ ref('video_stats') }}
),
parsed as (
  select
    *,
      coalesce((substring(duration_iso8601 from '(\\d+)H'))::int, 0) * 3600
    + coalesce((substring(duration_iso8601 from '(\\d+)M'))::int, 0) * 60
    + coalesce((substring(duration_iso8601 from '(\\d+)S'))::int, 0)
      as duration_seconds
  from base
)
select * from parsed