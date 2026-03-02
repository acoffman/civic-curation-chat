class Document < ApplicationRecord
  has_neighbors :embedding
  enum :document_source, [ :read_the_docs, :publication ]
end
