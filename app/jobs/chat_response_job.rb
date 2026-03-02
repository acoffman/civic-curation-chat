class ChatResponseJob < ApplicationJob
  def perform(chat_id, content)
    chat = Chat.find(chat_id)

    chat.with_instructions(Constants::CHAT_INSTRUCTIONS)
      .with_tool(SearchDocs)
      .with_schema(ChatResponseSchema)
      .ask(content) { |_chunk| }
  end
end
