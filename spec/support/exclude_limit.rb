# frozen_string_literal: true

RSpec.shared_context 'with exclude limit compatibility' do
  if RuboCop::ExcludeLimit.respond_to?(:read_limits)
    include_context 'with exclude limit tracking'
  end

  def exclude_limit_config(cop)
    if respond_to?(:read_exclude_limit)
      read_exclude_limit(cop)
    else
      cop.config_to_allow_offenses[:exclude_limit]
    end
  end
end
