require_relative 'linked_list'

class HashMap
  attr_accessor :capacity

  def initialize(capacity = 16)
    @load_factor = 0.75
    @capacity = capacity
    @bucket = Array.new(@capacity)
    @item_number = 0
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }

    hash_code
  end

  def set(key, value)
    hash_code = hash(key) % @capacity
    raise IndexError if hash_code.negative? || hash_code >= @bucket.length

    grow_bucket
    if @bucket[hash_code].nil?
      linked_list = LinkedList.new
      linked_list.append(key, value)
      @bucket[hash_code] = linked_list
      @item_number += 1
    else
      change = false
      @bucket[hash_code].traverse do |element|
        if element.key == key
          element.value = value
          change = true
          break
        end
      end
      if change == false
        @bucket[hash_code].append(key, value)
        @item_number += 1
      end
    end
  end

  def grow_bucket
    return nil if @item_number < (@load_factor * @capacity).floor

    @item_number = 0
    new_array = @bucket
    @bucket = Array.new(@capacity *= 2)
    new_array.compact.each do |list|
      list.traverse do |elem|
        key, value = elem.get_key_value_pair
        set(key, value)
      end
    end
  end

  def get(key)
    hash_code = hash(key) % @capacity
    element_at_key = @bucket[hash_code]
    unless element_at_key.nil?
      index_in_list = element_at_key.find_index_of_key(key)
      return element_at_key.at(index_in_list).value unless index_in_list.nil?
    end
    'key not in bucket'
  end

  def has?(key)
    !get(key).nil?
  end

  def remove(key)
    return unless has?(key)

    hash_code = hash(key) % @capacity
    element_at_key = @bucket[hash_code]
    index_in_list = element_at_key.find_index_of_key(key)
    element_at_key.remove_at(index_in_list)
    @item_number -= 1
  end

  def length
    @item_number
  end

  def clear
    @load_factor = 0.75
    @capacity = 16
    @bucket = Array.new(@capacity)
    @item_number = 0
  end

  def keys
    arr = []
    @bucket.compact.each do |list|
      list.traverse do |elem|
        arr.append(elem.key)
      end
    end
    arr
  end

  def values
    arr = []
    @bucket.compact.each do |list|
      list.traverse do |elem|
        arr.append(elem.value)
      end
    end
    arr
  end

  def entries
    arr = []
    @bucket.compact.each do |list|
      list.traverse do |elem|
        arr.append(elem.get_key_value_pair)
      end
    end
    arr
  end
end
