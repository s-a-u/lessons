module MyAttrAccessor
	
  def my_attr_accessor(*names)
    names.each do |name|
      var_name = "@#{name}".to_sym
      var_history = "@#{name}_history".to_sym
      
      define_method(name) { instance_variable_get(var_name) }
      
      define_method("#{name}=".to_sym) do |value|
        instance_variable_set(var_name, value)
        instance_variable_set(var_history, []) unless instance_variable_get(var_history)
        instance_variable_get(var_history) << value
      end

      define_method("#{name}_history") { instance_variable_get(var_history) }
    end
  end

end

module Validator

  def self.included(base) 
    base.extend ClassMethods
    base.send :include, InstanceMethods
  end

  module InstanceMethods
    def validate!
      self.class.class_variable_get(:@@validate_rules).each do |rule|
        value = instance_variable_get("@#{rule[:name]}".to_sym)
        case rule[:rule]
        when :format
          raise 'format error' unless value =~ rule[:arg]
        when :type
          raise 'type error' unless value.instance_of?(rule[:arg])
        when :presence
          raise 'presence' if value.nil? || value == ''
        end
      end
      true
    end
  end

  module ClassMethods
    def validate(name, rule, arg = nil)
      class_variable_set(:@@validate_rules, []) unless class_variable_defined?(:@@validate_rules)
      class_variable_get(:@@validate_rules) << {
        name: name,
        rule: rule,
        arg: arg
      }
    end
  end
end

class Test
  extend MyAttrAccessor
  include MyAttrAccessor
  include Validator
  # include MyAttrAccessor
  my_attr_accessor :a, :b, :c

  validate :a, :format, /^\d+$/
  validate :a, :presence
  validate :b, :presence
  validate :station, :type, RailwayStation

  @@seats = 45
end

class Train
  include Validator
  attr_accessor :number

  validate :number, :format, /\d{3}/
  validate :number, :type, String
  validate :number, :presence
end

