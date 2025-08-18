class Node
  attr_accessor :value, :next_node, :key

  def initialize
    @value = nil
    @next_node = nil
    @key = nil
  end

  def get_key_value_pair
    [@key, @value]
  end
end
