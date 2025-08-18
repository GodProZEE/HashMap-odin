require_relative 'node'

class LinkedList
  attr_accessor :key

  def initialize
    @head = nil
    @tail = nil
  end

  def append(key, value)
    inserted_node = Node.new
    inserted_node.value = value
    inserted_node.key = key

    if @head.nil?
      @head = inserted_node
      @tail = @head
    else
      @tail.next_node = inserted_node
      @tail = inserted_node
    end
  end

  def prepend(value)
    inserted_node = Node.new
    inserted_node.value = value
    inserted_node.key = key
    if @head.nil?
      @head = inserted_node
      @tail = @head
    else
      inserted_node.next_node = @head
      @head = inserted_node
    end
  end

  def size
    i = 0
    current_node = @head
    until current_node.nil?
      i += 1
      current_node = current_node.next_node
    end

    i
  end

  def empty?
    return true if size.zero?

    false
  end

  def head
    @head.value
  end

  def tail
    @tail.value
  end

  def at(index)
    if index > size - 1
      "Index is bigger than the list, the last index is #{size - 1}"
    else
      i = 0
      current_node = @head
      until i == index
        i += 1
        current_node = current_node.next_node
      end
      current_node
    end
  end

  def pop
    return nil if size.zero?

    current_last_node = @tail
    @tail = nil
    if size == 1
      @head = nil
    else
      current_node = @head
      i = 0
      while i != size - 2
        i += 1
        current_node = current_node.next_node
      end
      current_node.next_node = nil
      @tail = current_node
    end

    current_last_node.value
  end

  def contains?(value)
    current_node = @head
    flag = false
    i = 0
    while i <= size - 1 && flag == false
      if current_node.value == value
        flag = true
      else
        i += 1
        current_node = current_node.next_node
      end
    end
    flag
  end

  def find(value)
    current_node = @head
    i = 0
    while i <= size - 1
      return i if current_node.value == value

      i += 1
      current_node = current_node.next_node

    end

    'Value not in list'
  end

  def find_index_of_key(key)
    current_node = @head
    i = 0
    while i <= size - 1
      return i if current_node.key == key

      i += 1
      current_node = current_node.next_node

    end

    nil
  end

  def to_s
    current_node = @head
    until current_node.next_node.nil?
      print "#{current_node.value} -> "
      current_node = current_node.next_node
    end
    "#{@tail.value} -> nil"
  end

  def insert_at(value, index)
    if index.zero?
      prepend(value)
    elsif index == size - 1 || index == size
      append(value)
    elsif index < size - 1
      inserted_node = Node.new
      inserted_node.value = value
      prev_node = at(index - 1)
      next_node = at(index)
      prev_node.next_node = inserted_node
      inserted_node.next_node = next_node

    else
      puts 'Sorry, index is bigger than the list'
    end
  end

  def remove_at(index)
    if index > size
      puts "Sorry, there's no value at that index"
    elsif index == size - 1 || index == size
      return pop
    elsif index.zero?
      @head = @head.next_node
    else
      prev_node = at(index - 1)
      prev_node.next_node = at(index + 1)
    end

    self
  end

  def traverse
    i = 0
    current_node = @head
    until current_node.nil?
      i += 1
      yield(current_node)
      current_node = current_node.next_node
    end

    i
  end
end
