# frozen_string_literal: true

module RuboCop
  module Cop
    module RSpec
      # Helps check offenses with variable definitions
      module Variable
        extend RuboCop::NodePattern::Macros

        Subjects = RuboCop::RSpec::Language::Subjects
        Helpers = RuboCop::RSpec::Language::Helpers

        # @!method variable_definition?(node)
        def_node_matcher :variable_definition?, <<~PATTERN
          (send nil? {#Subjects.all #Helpers.all}
            $#variable_name_node? ...)
        PATTERN

        def variable_name_node?(node)
          %i[sym str dsym dstr].include?(node.type)
        end
      end
    end
  end
end
