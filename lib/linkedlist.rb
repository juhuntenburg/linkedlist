# frozen_string_literal: true
require_relative 'linkedlist/linked_list'
require_relative 'linkedlist/node'


list = LinkedList.new

list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')
list.prepend('dog')
list.append('ERROR')
list.pop

puts list
puts list.size
puts list.contains?('ERROR')
puts list.contains?('turtle')
puts list.at(4)
puts list.find('cat')

puts list.insert_at('NEW', 4)
puts list
puts list.remove_at(4)
puts list
puts list.remove_at(0)
puts list
puts list.remove_at(4)
puts list
