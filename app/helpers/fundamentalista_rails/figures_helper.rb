# frozen_string_literal: true

module FundamentalistaRails
  # Formats the gem's figures for the page: rates as percentages, amounts
  # in millions of the reporting currency, multiples with one decimal,
  # and a dash where the filing has no figure.
  module FiguresHelper
    DASH = '–'
    ACRONYMS = %w[roe roa roic ebitda ebit fcf pe ps pb ev peg sga capex eps].freeze

    # Turns a metric name into a label, keeping the acronyms upper case.
    def label(name)
      name.to_s.humanize.gsub(/\b(#{ACRONYMS.join('|')})\b/i, &:upcase)
    end

    def percent(value)
      value ? format('%.1f%%', value.to_f * 100) : DASH
    end

    def multiple(value)
      value ? format('%.1fx', value.to_f) : DASH
    end

    def amount(value, currency = 'USD')
      value ? "#{number_with_delimiter((value.to_f / 1_000_000).round)} M #{currency}" : DASH
    end

    def number(value, decimals = 2)
      value ? number_with_precision(value.to_f, precision: decimals, delimiter: ',') : DASH
    end

    def days(value)
      value ? "#{value.to_f.round} d" : DASH
    end

    def signal(value)
      case value
      when true then '✓'
      when false then '✗'
      else DASH
      end
    end
  end
end
