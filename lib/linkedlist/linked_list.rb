# frozen_string_literal: true
require_relative 'node'

class LinkedList
  attr_accessor :head

  def initialize
    @head = nil
    super
  end

  def traverse(current_node, target_value)
    until current_node.next_node == target_value
      current_node = current_node.next_node
    end
    return current_node
  end

  def tail
    head ? traverse(head, nil) : head
  end

  def append(value)
    new_node = Node.new(value, nil)
    head ? tail.next_node = new_node : self.head = new_node
  end

  def prepend(value)
    new_node = Node.new(value, head)
    self.head = new_node
  end

  def size
    count = 0
    current_node = head
    until current_node == nil
      current_node = current_node.next_node
      count += 1
    end
    return count
  end

  def at(index)
    current_node = head
    index.times {current_node = current_node.next_node}
    return current_node
  end

  def pop
    current_node = head
    until current_node.next_node == nil
      previous_node = current_node
      current_node = current_node.next_node
    end
    previous_node.next_node = nil
    return current_node
  end

  def contains?(value)
    current_node = head
    until current_node == nil || current_node.value == value
      current_node = current_node.next_node
    end
    current_node ? true : false
  end

  def find(value)
    count = 0
    current_node = head
    until current_node == nil || current_node.value == value
      current_node = current_node.next_node
      count += 1
    end
    current_node ? count : nil
  end

  def to_s
    str = ""
    current_node = head
    until current_node == nil
      str += "( #{current_node.value} ) -> "
      current_node = current_node.next_node
    end
    return str + "nil"
  end

  def insert_at(value, index)
    if index.zero?
      new_node = Node.new(value, head)
      self.head = new_node
    else
      prev_node = at(index-1)
      new_node = Node.new(value, prev_node.next_node)
      prev_node.next_node = new_node
    end
  end

  def remove_at(index)
    return nil if head == nil

    if index.zero?
      to_remove = head
      self.head = head.next_node
    else
      prev_node = at(index-1)
      to_remove = prev_node.next_node
      prev_node.next_node = to_remove.next_node
    end
    return to_remove
  end

end
