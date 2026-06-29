# frozen_string_literal: true

module ApplicationHelper
  include SettingsHelper
  include Pagy::Frontend

  def render_flash_stream
    turbo_stream.update "flash", partial: "common/flash"
  end

  def nav_bar(&)
    content_tag(:ul, class: "navbar-nav", &)
  end

  def nav_link(path, &)
    options = current_page?(path) ? { class: "nav-item active" } : { class: "nav-item" }
    content_tag(:li, options) do
      link_to(path, class: "nav-link", &)
    end
  end

  def settings_nav_link(&)
    options = current_page?(edit_space_path(@space)) || roles_page? ? { class: "nav-item active" } : { class: "nav-item" }
    content_tag(:li, options) do
      link_to(edit_space_path(@space), class: "nav-link", &)
    end
  end

  def roles_page?
    controller = "spaces/roles"
    actions = %w[index new edit]
    actions.any? { |action| params[:controller] == controller && params[:action] == action }
  end

  def user_spaces
    @user_spaces ||= current_user.spaces.order(:name).filter(&:active?)
  end

  def abbrev_name(name)
    name.blank? ? "?" : name.split.map(&:first).join(".")
  end

  def storybook_child_symbol(child_profile, size_classes: "h-12 w-12")
    symbol = storybook_symbols[storybook_symbol_index(child_profile)]
    label = "#{symbol.fetch(:label)} story symbol for #{child_profile.name}"

    content_tag(:span, class: "storybook-symbol #{size_classes} rounded-full", role: "img", aria: { label: label }) do
      tag.svg(
        xmlns: "http://www.w3.org/2000/svg",
        viewBox: "0 0 24 24",
        fill: "none",
        stroke: "currentColor",
        class: "h-1/2 w-1/2",
        aria: { hidden: true }
      ) do
        safe_join(symbol.fetch(:paths).map { |path| tag.path(**path) })
      end
    end
  end

  def demo_mode?
    ENV["DEMO_MODE"] == "true"
  end

  def inline_svg(path, options = {})
    file = File.read(Rails.root.join("app", "assets", "images", path))
    doc = Nokogiri::HTML::DocumentFragment.parse(file)
    svg = doc.at_css "svg"

    options.each { |key, value| svg[key.to_s] = value } if options.present?

    doc.to_html.html_safe
  end

  private

  def storybook_symbol_index(child_profile)
    seed = child_profile.id.presence || child_profile.name.to_s.bytes.sum
    seed.to_i % storybook_symbols.length
  end

  def storybook_symbols
    [
      {
        label: "Star",
        paths: [
          {
            d: "M12 3.5l2.4 5 5.5.8-4 3.9.9 5.5L12 16.1l-4.8 2.6.9-5.5-4-3.9 5.5-.8L12 3.5z",
            "stroke-linejoin": "round",
            "stroke-width": "1.7"
          }
        ]
      },
      {
        label: "Moon",
        paths: [
          {
            d: "M18.5 15.2A7.2 7.2 0 018.8 5.5 7.7 7.7 0 1018.5 15.2z",
            "stroke-linejoin": "round",
            "stroke-width": "1.7"
          }
        ]
      },
      {
        label: "Book",
        paths: [
          {
            d: "M5 5.5A2.5 2.5 0 017.5 3H20v16H7.5A2.5 2.5 0 005 21V5.5z",
            "stroke-linejoin": "round",
            "stroke-width": "1.7"
          },
          {
            d: "M5 5.5A2.5 2.5 0 017.5 8H20",
            "stroke-linecap": "round",
            "stroke-width": "1.7"
          }
        ]
      },
      {
        label: "Leaf",
        paths: [
          {
            d: "M5 19c8.5-.5 13-5 14-14-9.5 1-14 5.5-14 14z",
            "stroke-linejoin": "round",
            "stroke-width": "1.7"
          },
          {
            d: "M5 19c3.5-4.5 7.5-7.5 12-9",
            "stroke-linecap": "round",
            "stroke-width": "1.7"
          }
        ]
      },
      {
        label: "Sun",
        paths: [
          {
            d: "M12 8.2a3.8 3.8 0 100 7.6 3.8 3.8 0 000-7.6z",
            "stroke-width": "1.7"
          },
          {
            d: "M12 2.8v2.1M12 19.1v2.1M4.9 4.9l1.5 1.5M17.6 17.6l1.5 1.5M2.8 12h2.1M19.1 12h2.1M4.9 19.1l1.5-1.5M17.6 6.4l1.5-1.5",
            "stroke-linecap": "round",
            "stroke-width": "1.7"
          }
        ]
      }
    ]
  end
end
