class VoiceRequest < ApplicationRecord
  validates :text, presence: true

  # enum status: {
  #   pending: 'pending',
  #   processing: 'processing',
  #   completed: 'completed',
  #   failed: 'failed'
  # }
  
  # enum :status,
  #    pending: 'pending',
  #    processing: 'processing',
  #    completed: 'completed',
  #    _default: 'pending'

 enum :status, {
  pending: 0,
  processing: 1,
  completed: 2,
  failed: 3
}

end

# class VoiceRequest < ApplicationRecord
#   validates :text, presence: true
#   enum status: {
#     pending: 0,
#     processing: 1,
#     completed: 2,
#     failed: 3
#   }
# end

