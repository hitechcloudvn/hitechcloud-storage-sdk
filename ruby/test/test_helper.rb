# frozen_string_literal: true

require "minitest/autorun"
require "hitechcloud/storage"

# Fake HTTP sender: records requests and replays queued responses (no network).
class FakeSender
  attr_reader :calls

  def initialize(replies)
    @replies = replies.dup
    @calls = []
  end

  def call(request)
    @calls << request
    raise "unexpected request #{request[:url]}" if @replies.empty?

    @replies.shift
  end
end

module TestSupport
  NONCE = "abc123abc123abc123abc123abc123ab"

  def reply(status, body = "", headers = {})
    { status: status, headers: headers, body: body }
  end

  def ok
    reply(200, '{"ok":true}', { "content-type" => "application/json" })
  end

  def build(replies)
    sender = FakeSender.new(replies)
    client = HiTechCloudStorage::Client.new(
      base_url: "https://api.hitechcloud.vn/api", api_key: "test_key", api_secret: "test_secret",
      sender: sender, sleep: ->(_s) {}, clock: -> { 1_700_000_000_000 }, nonce: -> { NONCE }, env: {}
    )
    [client, sender]
  end

  def path_of(url)
    URI(url).path
  end
end
