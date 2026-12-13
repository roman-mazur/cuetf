package data

cloudflare_streams: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_streams")
	close({
		// The account identifier tag.
		account_id?: string

		// Alias for 'start'. Returns videos created after this date/time (RFC 3339 format).
		after?: string

		// Lists videos in ascending order of creation.
		asc?: bool

		// Alias for 'end'. Returns videos created before this date/time (RFC 3339 format).
		before?: string

		// A user-defined identifier for the media creator.
		creator?: string

		// Lists videos created before the specified date.
		end?: string

		// Filter by video ID(s). Can be a single ID or a comma-separated list of IDs.
		id?: string

		// Includes the total number of videos associated with the submitted query parameters.
		include_counts?: bool

		// Maximum number of videos to return (default 1000, max 1000).
		limit?: number

		// Filter by live input ID to find videos associated with a specific live stream.
		live_input_id?: string

		// Max items to fetch, default: 1000
		max_items?: number

		// Filter by video name/UID(s). Can be a single name or a comma-separated list.
		name?: string

		// The items returned by the data source
		result?: matchN(1, [close({
			// Lists the origins allowed to display the video. Enter allowed origin domains
			// in an array and use `*` for wildcard subdomains. Empty arrays allow the
			// video to be viewed on any origin.
			allowed_origins?: [...string]
			input?: close({
				// The video height in pixels. A value of `-1` means the height is unknown. The
				// value becomes available after the upload and before the video is ready.
				height?: number

				// The video width in pixels. A value of `-1` means the width is unknown. The
				// value becomes available after the upload and before the video is ready.
				width?: number
			})

			// The unique identifier of the source video this video was clipped from.
			clipped_from?: string
			playback?: close({
				// DASH Media Presentation Description for the video.
				dash?: string

				// The HLS manifest for the video.
				hls?: string
			})

			// The date and time the media item was created.
			created?: string

			// Public details for the video including title, share link, channel link, and logo.
			public_details?: close({
				channel_link?: string
				logo?:         string
				media_id?:     number
				share_link?:   string
				title?:        string
			})

			// A user-defined identifier for the media creator.
			creator?: string

			// Specifies a detailed status for a video. If the `state` is `inprogress` or
			// `error`, the `step` field returns `encoding` or `manifest`. If the `state`
			// is `inprogress`, `pctComplete` returns a number between 0 and 100 to
			// indicate the approximate percent of completion. If the `state` is `error`,
			// `errorReasonCode` and `errorReasonText` provide additional details.
			status?: close({
				// Specifies why the video failed to encode. This field is empty if the video is
				// not in an `error` state. Preferred for programmatic use.
				error_reason_code?: string

				// Specifies why the video failed to encode using a human readable error message
				// in English. This field is empty if the video is not in an `error` state.
				error_reason_text?: string

				// Indicates the size of the entire upload in bytes. The value must be a non-negative integer.
				pct_complete?: string

				// Specifies the processing status for all quality levels for a video.
				// Available values: "pendingupload", "downloading", "queued", "inprogress",
				// "ready", "error", "live-inprogress".
				state?: string
			})

			// The account's unique customer code.
			customer_code?: string
			watermark?: close({
				// The date and a time a watermark profile was created.
				created?: string

				// The source URL for a downloaded image. If the watermark profile was created
				// via direct upload, this field is null.
				downloaded_from?: string

				// The height of the image in pixels.
				height?: number

				// A short description of the watermark profile.
				name?: string

				// The translucency of the image. A value of `0.0` makes the image completely
				// transparent, and `1.0` makes the image completely opaque. Note that if the
				// image is already semi-transparent, setting this to `1.0` will not make the
				// image completely opaque.
				opacity?: number

				// The whitespace between the adjacent edges (determined by position) of the
				// video and the image. `0.0` indicates no padding, and `1.0` indicates a fully
				// padded video width or length, as determined by the algorithm.
				padding?: number

				// The location of the image. Valid positions are: `upperRight`, `upperLeft`,
				// `lowerLeft`, `lowerRight`, and `center`. Note that `center` ignores the
				// `padding` parameter.
				position?: string

				// The size of the image relative to the overall size of the video. This
				// parameter will adapt to horizontal and vertical videos automatically. `0.0`
				// indicates no scaling (use the size of the image as-is), and `1.0 `fills the
				// entire video.
				scale?: number

				// The size of the image in bytes.
				size?: number

				// The unique identifier for a watermark profile.
				uid?: string

				// The width of the image in pixels.
				width?: number
			})

			// The duration of the video in seconds. A value of `-1` means the duration is
			// unknown. The duration becomes available after the upload and before the
			// video is ready.
			duration?: number

			// Specifies whether to generate a preview rendition before the standard
			// encoding ladder. `default` generates only the standard encoding ladder.
			// `previewFirst` generates a preview rendition first.
			// Available values: "default", "previewFirst".
			encoding_mode?: string

			// The live input ID used to upload a video with Stream Live.
			live_input?: string

			// The maximum duration in seconds for a video upload. Can be set for a video
			// that is not yet uploaded to limit its duration. Uploads that exceed the
			// specified duration will fail during processing. A value of `-1` means the
			// value is unknown.
			max_duration_seconds?: number

			// The maximum size in bytes for the video upload.
			max_size_bytes?: number

			// A user modifiable key-value store used to reference other systems of record for managing videos.
			meta?: string

			// The date and time the media item was last modified.
			modified?: string

			// The video's preview page URI. This field is omitted until encoding is complete.
			preview?: string

			// Reports the current status of preview generation. This value is `null` when
			// `encodingMode` is `default`.
			// Available values: "pending", "ready", "error", "not-eligible-container",
			// "not-eligible-video-codec", "not-eligible-audio-codec",
			// "not-eligible-resolution", "not-eligible-bitrate", "not-eligible-gop",
			// "not-eligible-pixel-format", "not-eligible-edit-list".
			preview_status?: string

			// Indicates whether the video is playable. The field is empty if the video is
			// not ready for viewing or the live stream is still in progress.
			ready_to_stream?: bool

			// Indicates the time at which the video became playable. The field is empty if
			// the video is not ready for viewing or the live stream is still in progress.
			ready_to_stream_at?: string

			// Indicates whether the video can be a accessed using the UID. When set to
			// `true`, a signed token must be generated with a signing key to view the
			// video.
			require_signed_urls?: bool

			// Indicates the date and time at which the video will be deleted. Omit the
			// field to indicate no change, or include with a `null` value to remove an
			// existing scheduled deletion. If specified, must be at least 30 days from
			// upload time.
			scheduled_deletion?: string

			// The size of the media item in bytes.
			size?: number

			// The media item's thumbnail URI. This field is omitted until encoding is complete.
			thumbnail?: string

			// The timestamp for a thumbnail image calculated as a percentage value of the
			// video's duration. To convert from a second-wise timestamp to a percentage,
			// divide the desired timestamp by the total duration of the video. If this
			// value is not set, the default thumbnail image is taken from 0s of the video.
			thumbnail_timestamp_pct?: number

			// A Cloudflare-generated unique identifier for a media item.
			uid?: string

			// The date and time when the video upload URL is no longer valid for direct user uploads.
			upload_expiry?: string

			// The date and time the media item was uploaded.
			uploaded?: string
		}), [...close({
			// Lists the origins allowed to display the video. Enter allowed origin domains
			// in an array and use `*` for wildcard subdomains. Empty arrays allow the
			// video to be viewed on any origin.
			allowed_origins?: [...string]
			input?: close({
				// The video height in pixels. A value of `-1` means the height is unknown. The
				// value becomes available after the upload and before the video is ready.
				height?: number

				// The video width in pixels. A value of `-1` means the width is unknown. The
				// value becomes available after the upload and before the video is ready.
				width?: number
			})

			// The unique identifier of the source video this video was clipped from.
			clipped_from?: string
			playback?: close({
				// DASH Media Presentation Description for the video.
				dash?: string

				// The HLS manifest for the video.
				hls?: string
			})

			// The date and time the media item was created.
			created?: string

			// Public details for the video including title, share link, channel link, and logo.
			public_details?: close({
				channel_link?: string
				logo?:         string
				media_id?:     number
				share_link?:   string
				title?:        string
			})

			// A user-defined identifier for the media creator.
			creator?: string

			// Specifies a detailed status for a video. If the `state` is `inprogress` or
			// `error`, the `step` field returns `encoding` or `manifest`. If the `state`
			// is `inprogress`, `pctComplete` returns a number between 0 and 100 to
			// indicate the approximate percent of completion. If the `state` is `error`,
			// `errorReasonCode` and `errorReasonText` provide additional details.
			status?: close({
				// Specifies why the video failed to encode. This field is empty if the video is
				// not in an `error` state. Preferred for programmatic use.
				error_reason_code?: string

				// Specifies why the video failed to encode using a human readable error message
				// in English. This field is empty if the video is not in an `error` state.
				error_reason_text?: string

				// Indicates the size of the entire upload in bytes. The value must be a non-negative integer.
				pct_complete?: string

				// Specifies the processing status for all quality levels for a video.
				// Available values: "pendingupload", "downloading", "queued", "inprogress",
				// "ready", "error", "live-inprogress".
				state?: string
			})

			// The account's unique customer code.
			customer_code?: string
			watermark?: close({
				// The date and a time a watermark profile was created.
				created?: string

				// The source URL for a downloaded image. If the watermark profile was created
				// via direct upload, this field is null.
				downloaded_from?: string

				// The height of the image in pixels.
				height?: number

				// A short description of the watermark profile.
				name?: string

				// The translucency of the image. A value of `0.0` makes the image completely
				// transparent, and `1.0` makes the image completely opaque. Note that if the
				// image is already semi-transparent, setting this to `1.0` will not make the
				// image completely opaque.
				opacity?: number

				// The whitespace between the adjacent edges (determined by position) of the
				// video and the image. `0.0` indicates no padding, and `1.0` indicates a fully
				// padded video width or length, as determined by the algorithm.
				padding?: number

				// The location of the image. Valid positions are: `upperRight`, `upperLeft`,
				// `lowerLeft`, `lowerRight`, and `center`. Note that `center` ignores the
				// `padding` parameter.
				position?: string

				// The size of the image relative to the overall size of the video. This
				// parameter will adapt to horizontal and vertical videos automatically. `0.0`
				// indicates no scaling (use the size of the image as-is), and `1.0 `fills the
				// entire video.
				scale?: number

				// The size of the image in bytes.
				size?: number

				// The unique identifier for a watermark profile.
				uid?: string

				// The width of the image in pixels.
				width?: number
			})

			// The duration of the video in seconds. A value of `-1` means the duration is
			// unknown. The duration becomes available after the upload and before the
			// video is ready.
			duration?: number

			// Specifies whether to generate a preview rendition before the standard
			// encoding ladder. `default` generates only the standard encoding ladder.
			// `previewFirst` generates a preview rendition first.
			// Available values: "default", "previewFirst".
			encoding_mode?: string

			// The live input ID used to upload a video with Stream Live.
			live_input?: string

			// The maximum duration in seconds for a video upload. Can be set for a video
			// that is not yet uploaded to limit its duration. Uploads that exceed the
			// specified duration will fail during processing. A value of `-1` means the
			// value is unknown.
			max_duration_seconds?: number

			// The maximum size in bytes for the video upload.
			max_size_bytes?: number

			// A user modifiable key-value store used to reference other systems of record for managing videos.
			meta?: string

			// The date and time the media item was last modified.
			modified?: string

			// The video's preview page URI. This field is omitted until encoding is complete.
			preview?: string

			// Reports the current status of preview generation. This value is `null` when
			// `encodingMode` is `default`.
			// Available values: "pending", "ready", "error", "not-eligible-container",
			// "not-eligible-video-codec", "not-eligible-audio-codec",
			// "not-eligible-resolution", "not-eligible-bitrate", "not-eligible-gop",
			// "not-eligible-pixel-format", "not-eligible-edit-list".
			preview_status?: string

			// Indicates whether the video is playable. The field is empty if the video is
			// not ready for viewing or the live stream is still in progress.
			ready_to_stream?: bool

			// Indicates the time at which the video became playable. The field is empty if
			// the video is not ready for viewing or the live stream is still in progress.
			ready_to_stream_at?: string

			// Indicates whether the video can be a accessed using the UID. When set to
			// `true`, a signed token must be generated with a signing key to view the
			// video.
			require_signed_urls?: bool

			// Indicates the date and time at which the video will be deleted. Omit the
			// field to indicate no change, or include with a `null` value to remove an
			// existing scheduled deletion. If specified, must be at least 30 days from
			// upload time.
			scheduled_deletion?: string

			// The size of the media item in bytes.
			size?: number

			// The media item's thumbnail URI. This field is omitted until encoding is complete.
			thumbnail?: string

			// The timestamp for a thumbnail image calculated as a percentage value of the
			// video's duration. To convert from a second-wise timestamp to a percentage,
			// divide the desired timestamp by the total duration of the video. If this
			// value is not set, the default thumbnail image is taken from 0s of the video.
			thumbnail_timestamp_pct?: number

			// A Cloudflare-generated unique identifier for a media item.
			uid?: string

			// The date and time when the video upload URL is no longer valid for direct user uploads.
			upload_expiry?: string

			// The date and time the media item was uploaded.
			uploaded?: string
		})]])

		// Provides a partial word match of the `name` key in the `meta` field. Slow for
		// medium to large video libraries. May be unavailable for very large
		// libraries.
		search?: string

		// Lists videos created after the specified date.
		start?: string

		// Specifies the processing status for all quality levels for a video.
		// Available values: "pendingupload", "downloading", "queued", "inprogress",
		// "ready", "error", "live-inprogress".
		status?: string

		// Specifies whether the video is `vod` or `live`.
		type?: string

		// Provides a fast, exact string match on the `name` key in the `meta` field.
		video_name?: string
	})
}
