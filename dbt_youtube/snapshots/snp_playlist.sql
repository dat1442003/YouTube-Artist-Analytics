{% snapshot snp_playlist %}
{{
  config(
    target_schema='YOUTUBE_SNAP',
    unique_key='playlist_id',
    strategy='check',
    check_cols=[
      'playlist_title',
      'playlist_desc',
      'published_at',
      'channel_id',
      'item_count',
      'playlist_thumbnail_url'
    ]
  )
}}

select
  playlist_id,
  PLAYLIST_TITLE              as playlist_title,
  PLAYLIST_DESC               as playlist_desc,
  "PUBLISHED_AT"              as published_at,
  channel_id,
  "ITEM_COUNT"                as item_count,
  "PLAYLIST_THUMBNAIL_URL"    as playlist_thumbnail_url
from {{ ref('stg_playlists') }}

{% endsnapshot %}
