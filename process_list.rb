# arr = book_list.split("\n")
# puts arr[0]

File.foreach('./example_list.txt', chomp: true) do |line|
  puts line
end
