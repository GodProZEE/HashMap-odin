require_relative 'linked_list'

class HashMap
  def initialize
    @load_factor = 0.75
    @capacity = 16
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
    hash_code = hash(key) % @capacity + 1
    raise IndexError if hash_code.negative? || hash_code >= @bucket.length

    if @bucket[hash_code].nil?
      linked_list = LinkedList.new
      linked_list.append(key, value)
      @bucket[hash_code] = linked_list
    else
      @bucket[hash_code].append(key, value)
    end
    @item_number += 1
  end

  def grow_bucket
    if !(@item_number >= @load_factor * @item_number)
      nil
    else
      @item_number = 0
      new_array = @bucket
      @bucket = Array.new(@capacity *= 2)
      new_array.compact.each do |list|
        loop do
          key, value = list.at(0).get_key_value_pair
          set(key, value)
          list = list.remove_at(0)
          break if list.empty?
        end
      end
    end
  end

  def get(key)
    hash_code = hash(key) % @capacity + 1
    element_at_key = @bucket[hash_code]
    unless element_at_key.nil?
      index_in_list = element_at_key.find_index_of_key(key)
      return element_at_key.at(index_in_list).value unless index_in_list.nil?
    end
    'key not in bucket'
  end
end

hash = HashMap.new
hash.set('Sita', 'I am the old value')
hash.set('Rama', 'I am the new value')

p hash.get('Rama')
