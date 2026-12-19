class MemoOrganizer
  def initialize(raw_memo)
    @raw_memo = raw_memo
  end

  def call
    {
      issue: "（仮）#{@raw_memo.truncate(20)} から読み取った課題",
      proposal: "（仮）提案内容",
      next_action: "（仮）次の行動",
      next_action_due_on: Date.current + 7
    }
  end
end