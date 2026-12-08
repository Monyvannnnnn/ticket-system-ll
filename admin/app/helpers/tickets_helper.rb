module TicketsHelper
    def format_price(price)
        number_to_currency(price)
    end

    def stock_badge(stock)
        if stock > 0
            content_tag(:span, "#{stock} left", class: "px-2 py-1 text-xs font-meduim rounded bg-emerald-100 text-emerald-800")
        else
            content_tag(:span, "Sold Out", class:"px-2 py-1 text-xs font-medium font-medium rounded bg-red-100 text-red-800")
        end
    end
end
