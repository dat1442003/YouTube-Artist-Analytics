{{ config(materialized='view' ,
    tags=['bronze']) }}

select
  channel_id,
  title,
  "customUrl"           as customurl,
  "publishedAt"::timestamp as published_at,
  country,
  "subscriberCount"::bigint as subscriber_count,
  "viewCount"::bigint      as view_count,
  "videoCount"::bigint     as video_count, 
  thumbnail_high           as channel_thumbnail_url
from {{ ref('channels') }}