module Spree
  module Admin
    class MaterialsController < ResourceController
      # 素材メニューはサイドバーのストアフロント配下に置いているため、
      # 設定エリア扱い(SettingsConcern)にせず通常レイアウト(spree/admin)を使う。
      # これでストアフロントのサブナビが表示され、設定サイドバーに切り替わらない。

      private

      def scope
        Spree::Material.all.order(created_at: :desc)
      end

      def find_resource
        scope.find_by(id: params[:id])
      end

      def collection
        return @collection if @collection.present?

        params[:q] ||= {}
        @collection = scope

        @search = @collection.ransack(params[:q])
        @collection = @search.result.page(params[:page]).per(params[:per_page])
      end

      def location_after_save
        admin_materials_path
      end

      def permitted_resource_params
        params.require(:material).permit(:attachment)
      end
    end
  end
end
