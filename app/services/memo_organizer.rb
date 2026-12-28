require "net/http"
require "json"

class MemoOrganizer
  class Error < StandardError; end

  MODEL = "gemini-3.1-flash-lite"
  ENDPOINT = "https://generativelanguage.googleapis.com/v1beta/models/#{MODEL}:generateContent"

  def initialize(raw_memo)
    @raw_memo = raw_memo
  end

  def call
    response = post_to_gemini
    unless response.is_a?(Net::HTTPSuccess)
      Rails.logger.error("Gemini API error: #{response.code} #{response.body}")
      raise Error, "AIで整理できませんでした（エラーコード：#{response.code}}）。時間をおいてもう一度お試しください。"
    end

    body = JSON.parse(response.body)
    text = body.dig("candidates", 0, "content", "parts", 0, "text")
    result = JSON.parse(text)

    {
      issue: result["issue"],
      proposal: result["proposal"],
      next_action: result["next_action"],
      next_action_due_on: parse_date(result["next_action_due_on"])
    }
  rescue Net::OpenTimeout, Net::ReadTimeout, SocketError
    raise Error, "AIに接続できませんでした。時間をおいてもう一度お試しください。"
  rescue JSON::ParserError, TypeError
    raise Error, "AIの返事を読み取れませんでした。もう一度お試しください。"
  end

  private_class_method
  def post_to_gemini
    uri = URI(ENDPOINT)
    request = Net::HTTP::Post.new(uri)
    request["Content-Type"] = "application/json"
    request["x-goog-api-key"] = Rails.application.credentials.dig(:gemini, :api_key)
    request.body = request_body.to_json

    Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 60) do |http|
      http.request(request)
    end
  end

  def request_body
    {
      contents: [{ parts: [{ text: prompt }] }],
      generationConfig: {
        responseMimeType: "application/json",
        responseSchema: {
          type: "OBJECT",
          properties: {
            issue: { type: "STRING" },
            proposal: { type: "STRING" },
            next_action: { type: "STRING" },
            next_action_due_on: { type: "STRING" }
          },
          required: %w[issue proposal next_action next_action_due_on]
        }
      }
    }
  end

  def prompt
    <<~PROMPT
      あなたは営業担当者のアシスタントです。
      次の商談メモを読み、以下の4項目に整理してください。

      -issue: 顧客の困りごと
      - proposal: 提案した内容、または提案できそうな内容
      -next_action: 営業担当者が次にやること（短い1文）
      -next_action_due_on: 次の行動の期限（YYYY-MM-DD形式）。メモから決められない場合は空文字

      メモに書かれていないことは推測で書かず、空文字にしてください。
      今日の日付は#{Date.current}です。「来週」などは、この日付を基準にしてください。

      商談メモ:
      #{@raw_memo}
    PROMPT
  end

  def parse_date(value)
    Date.parse(value)
  rescue ArgumentError, TypeError
    nil
  end
end