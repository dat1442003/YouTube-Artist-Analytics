{{ config(materialized='view' ,
    tags=['bronze']) }}


select
  "playlistItem_id"                          as playlist_item_id,
  playlist_id,
  channel_id,
  video_id,
  video_title,
  video_desc,
  nullif(added_to_playlist_at, '')::timestamptz    as added_to_playlist_at,
  nullif(video_published_at, '')::timestamptz      as video_published_at,
  case
    when position_in_playlist::text ~ '^[0-9]+$' then position_in_playlist::int
    else null
  end                                              as position_in_playlist,
  snippet__thumbnails__maxres__url          as video_thumbnail_url_in_playlist
from {{ ref('playlist_items') }}