require_relative 'lib/hashmap'

test = HashMap.new
test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')
# p test.capacity
test.set('moon', 'silver')
test.set('moon', 'blue')
test.set('jacket', 'blue')
test.set('zee', 'ee')
test.set('aiz', 'ee')
test.set('mam', 'ee')
# p test.keys
# p test.values

test.remove('jacket')
test.clear
p test.capacity
p test
p test.entries
p test.values
p test.keys

p test.length
