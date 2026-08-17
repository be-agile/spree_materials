module Spree
  class Material < Spree::Asset
    include Rails.application.routes.url_helpers
    include Spree::ImageMethods

    validates :attachment, attached: true

    def image?
      attachment.content_type.start_with?('image/')
    end

    # Spree 5.2(Ransack 4.x)は検索・ソート対象を明示的に allowlist することを要求する。
    # Spree::Asset のデフォルトに加え、admin 一覧でソート・検索しうる固有カラムを許可する。
    def self.ransackable_attributes(_auth_object = nil)
      super | %w[attachment_file_name attachment_content_type attachment_updated_at position]
    end
  end
end
