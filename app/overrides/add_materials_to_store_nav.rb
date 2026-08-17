Deface::Override.new(
  virtual_path: 'spree/admin/shared/sidebar/_storefront_nav',
  name: 'add_materials_to_store_nav',
  insert_before: "erb[loud]:contains('nav_item(Spree.t(:settings)')",
  text: <<-HTML
      <% if can?(:manage, Spree::Material) %>
        <%= nav_item(Spree.t(:materials), spree.admin_materials_path) %>
      <% end %>
  HTML
)
