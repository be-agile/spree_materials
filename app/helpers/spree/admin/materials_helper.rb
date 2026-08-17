module Spree
  module Admin
    module MaterialsHelper
      def format_material_created_at(material)
        material.created_at.strftime("%Y-%m-%d %H:%M:%S")
      end

      def material_full_url(material)
        url = material.original_url
        uri = URI.parse(url)
        if uri.host.nil?
          return request.base_url + url
        end

        url
      rescue URI::InvalidURIError
        url
      end
    end
  end
end
