# Book Class

class Book
  attr_accessor :title, :author, :isbn

  def initialize(title, author, isbn)
    @title = title
    @author = author
    @isbn = isbn
  end
end

# Inventory Class

class Inventory

  attr_reader :books

  def initialize
    @books = []
  end

  def add_book(book)
    @books << book
  end

  def list_books

    if @books.empty?
      puts "No books found"
      return
    end

    @books.each do |book|

      puts "Title: #{book.title}"
      puts "Author: #{book.author}"
      puts "ISBN: #{book.isbn}"
      puts "----------------"

    end

  end

  def remove_book(isbn)

    @books.reject! do |book|
      book.isbn == isbn
    end

  end

  def save_to_file

    File.open("books.txt", "w") do |file|

      @books.each do |book|

        file.puts(
          "#{book.title},#{book.author},#{book.isbn}"
        )

      end

    end

  end

  def load_from_file

    return unless File.exist?("books.txt")

    File.readlines("books.txt").each do |line|

      title, author, isbn = line.chomp.split(",")

      book = Book.new(
        title,
        author,
        isbn
      )

      @books << book

    end

  end

  
  # Bonus =============================

  def search_by_isbn(isbn)

    @books.find do |book|
      book.isbn == isbn
    end

  end

  def search_by_title(title)

    @books.select do |book|

      book.title.downcase.include?(
        title.downcase
      )

    end

  end

  def search_by_author(author)

    @books.select do |book|

      book.author.downcase.include?(
        author.downcase
      )

    end

  end

  def sort_books

    @books.sort_by! do |book|
      book.isbn
    end

  end

end

# inventory = Inventory.new
# book1 = Book.new(
#   "Ruby Basics",
#   "John",
#   "123"
# )
# inventory.add_book(book1)


# Start the program =================================


inventory = Inventory.new

inventory.load_from_file

book1 = Book.new(
  "Ruby Basics",
  "John",
  "111"
)

book2 = Book.new(
  "Rails Intro",
  "Mike",
  "222"
)

inventory.add_book(book1)
inventory.add_book(book2)

inventory.save_to_file

puts "Books List:"
puts "================"

inventory.list_books

# test remove

# inventory.remove_book("111")
# inventory.save_to_file
# inventory.list_books

puts
puts "Search By ISBN"
puts "================"

book = inventory.search_by_isbn("111")

if book
  puts "Found: #{book.title}"
else
  puts "Book not found"
end

puts
puts "Search By Title"
puts "================"

books = inventory.search_by_title("Ruby")

books.each do |book|
  puts book.title
end

puts
puts "Search By Author"
puts "================"

books = inventory.search_by_author("John")

books.each do |book|
  puts book.title
end

puts
puts "Sort Books By ISBN"
puts "================"

inventory.sort_books

inventory.list_books