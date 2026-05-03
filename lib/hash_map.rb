class HashMap 
  attr_reader :capacity, :buckets
  def initialize 
    
    @load_factor = 0.75
    @capacity = 16
    @buckets = Array.new(@capacity)
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
        
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
        
    hash_code % @buckets.length
  end

  def set (key, value)
    node = HashNode.new(key, value)

    index = hash(key) 
    raise IndexError if index.negative? || index >= @buckets.length

    bucket = @buckets[index]
    if bucket.nil?
      @buckets[index] = node  
      update_capacity
      return 
    end
     
    # find if bucket 
    # 1. key already used we only replace the value of the node
    loop do 
      return bucket.value = node.value if bucket.key == node.key
       
      break if bucket.next_node.nil?

      bucket = bucket.next_node
    end
    # 2. key not already used, we add the node and modifiy previous node with next_node
    bucket.next_node = node 
    update_capacity 
  end

  def update_capacity
    # update capacity if load_factor reached 
    if load_factor_reached? 
      double_capacity_size
      create_new_buckets
    end
  end

  def load_factor_reached?
    length >= @load_factor * @capacity 
  end

  def double_capacity_size
    @capacity = @capacity * 2
  end

  def create_new_buckets
    key_value_pairs = entries
    @buckets = Array.new(@capacity)
    key_value_pairs.each do |pair|
      key = pair[0]
      value = pair[1]
      set(key, value)
    end
  end

  def get(key)
    index = hash(key)
    bucket = @buckets[index]
    return nil if bucket.nil?

    loop do 
      return bucket.value if bucket.key == key
      return nil if bucket.next_node = nil 
      bucket = bucket.next_node 
    end
  end

  def has?(key)
    index = hash(key)
    bucket = @buckets[index]
    return false if bucket.nil?

    loop do 
      return true if bucket.key == key
      return false if bucket.next_node = nil 
      bucket = bucket.next_node 
    end
  end

  def remove(key)
    index = hash(key)
    bucket = @buckets[index]
    return nil if bucket.nil?
    if bucket.key == key 
      @buckets[index] = bucket.next_node
      return bucket.value 
    end

    return nil if bucket.next_node.nil? 

    loop do 
      next_node = bucket.next_node
      if next_node.key == key 
        bucket.next_node = next_node.next_node 
        return next_node.value 
      end 
      return nil if next_node.next_node.nil?
      bucket = bucket.next_node
    end 
  end

  def length
    @buckets.reduce(0) do |count, node|
      count += count_nodes(node)
    end

  end

  def count_nodes(node)
      return 0 if node.nil?
      return 1 + count_nodes(node.next_node)
  end
  
  def clear
    @capacity = 16
    @buckets = Array.new(@capacity)
  end

  def keys
    collect_every('key')
  end

  def values
    collect_every('value')
    
  end

  def collect_every(variable)
    @buckets.reduce(Array.new) do |list, bucket|
      next list if bucket.nil?
      loop do  
        list << bucket.send(variable)
        break if bucket.next_node.nil?
        bucket = bucket.next_node
      end
      list 
    end
  end

  def entries
    @buckets.reduce(Array.new) do |list, bucket|
      next list if bucket.nil?
      loop do  
        list << [bucket.key, bucket.value]
        break if bucket.next_node.nil?
        bucket = bucket.next_node
      end
      list 
    end
  end






  class HashNode
      attr_accessor :value, :next_node
      attr_reader :key
      def initialize(key, value)
        @key = key
        @value = value
        @next_node = nil 
      end
      
  end
end 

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

test.set('moon', 'silver')

test.set('moon', 'red')


p test.entries

p test.has? "kite"

p test.remove "kite"

p test.has? "kite"

p test.entries



