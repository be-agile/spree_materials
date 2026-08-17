# frozen_string_literal: true

# Spree 5.2+ の新ナビゲーションシステム(legacy_sidebar_navigation=false)に対応。
# 旧来は _storefront_nav.html.erb の deface override(legacy)で「素材」メニューを
# 追加していたが、新システムでは legacy のナビが使われず無視される。
#
# 「素材」はサイドバーの「ストアフロント」配下の子メニューとして、
# 「ページ」(position 20)と「設定」(position 40)の間に置く。
Rails.application.config.after_initialize do
  sidebar_nav = Spree.admin.navigation.sidebar
  next unless sidebar_nav.exists?(:storefront)

  sidebar_nav.add :materials,
                  label: :materials,
                  url: :admin_materials_path,
                  parent: :storefront,
                  position: 30,
                  active: -> { controller_name == 'materials' },
                  if: -> { can?(:manage, Spree::Material) }
end
