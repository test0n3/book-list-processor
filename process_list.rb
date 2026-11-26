# frozen_string_literal: true

BOOKS_EXTENSIONS = %w[epub mobi pdf chm azw3 mp4 mp3 lit txt].freeze

# clean_input
# - remove quotation from string

def clean_input(input_line)
  if (input_line.start_with?("'") && input_line.end_with?("'")) || (input_line.start_with?('"') && input_line.end_with?('"'))
    input_line = input_line[1... -1]
  end
  input_line
end

# title_of
# - return only the book's title

def title_of(input_line)

  temp_title_list = remove_extension(input_line).split(' - ').map(&:strip)
  temp_title_list[1] || temp_title_list[0]
end

  # TODO pending tasks
  # - remove quotes, but quotes are only available for files that include spaces
  # - punctuation removal, whitespace collapse 

def remove_extension(input_line)
  normalize_input_line = clean_input(input_line).unicode_normalize(:nfkc)
  temp_extension = normalize_input_line.split('.').last

  if BOOKS_EXTENSIONS.include?(temp_extension.downcase)
    normalize_input_line = normalize_input_line.gsub(".#{temp_extension}", "")
  end

  normalize_input_line
end

# read input.txt
input_file = File.readlines('input.txt', chomp: true)
puts "input size: #{input_file.size}"

# Print input.txt content
# input_file.each do |line|
#   puts "line: #{line} - #{title_of(line)}"
# end
# puts "input_file size: #{input_file.size}"

unique = input_file.uniq { |line| title_of(line).downcase }
puts "unique size: #{unique.size}"

unique = unique.map do |line| 
  remove_extension(line)
end

# Print the unique books
# puts "\nunique"
# puts "======"
# unique.each do |line|
  # puts "#{line}"
# end

File.write('unique_input.txt', unique.join("\n") + "\n")
