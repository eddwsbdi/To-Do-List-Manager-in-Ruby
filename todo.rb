# To-Do List Manager in Ruby

class TodoList
  def initialize
    @tasks = []
  end

  def add(title)
    @tasks << { title: title, done: false }
    puts "Added: #{title}"
  end

  def list
    if @tasks.empty?
      puts "No tasks yet."
      return
    end

    @tasks.each_with_index do |task, i|
      mark = task[:done] ? "[x]" : "[ ]"
      puts "#{i + 1}. #{mark} #{task[:title]}"
    end
  end

  def complete(number)
    task = @tasks[number - 1]
    if task && number > 0
      task[:done] = true
      puts "Completed: #{task[:title]}"
    else
      puts "Invalid task number."
    end
  end

  def delete(number)
    if number > 0 && number <= @tasks.size
      removed = @tasks.delete_at(number - 1)
      puts "Deleted: #{removed[:title]}"
    else
      puts "Invalid task number."
    end
  end
end

todo = TodoList.new

loop do
  puts "\n=== To-Do List ==="
  puts "1. Add task"
  puts "2. Show tasks"
  puts "3. Mark task as done"
  puts "4. Delete task"
  puts "5. Quit"
  print "Choose: "

  case gets.chomp
  when "1"
    print "Task: "
    todo.add(gets.chomp)
  when "2"
    todo.list
  when "3"
    print "Task number: "
    todo.complete(gets.chomp.to_i)
  when "4"
    print "Task number: "
    todo.delete(gets.chomp.to_i)
  when "5"
    puts "Goodbye!"
    break
  else
    puts "Invalid choice."
  end
end
