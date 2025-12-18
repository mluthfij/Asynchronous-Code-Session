require 'terminal-table'
require 'faker'
require 'debug'

class Book
  def initialize
    @books = []

    create_books if @books.empty?
  end

  def create_books
    5.times do |i|
      @books << {
        id: i+1,
        title: Faker::Book.title,
        author: Faker::Book.author,
        status: "Available"
      }
    end
  end

  def table
    rows = []

    @books.each do |book|
      rows << [
          book[:id], book[:title], book[:author], book[:status]
      ]
    end

    puts Terminal::Table.new :rows => rows
  end

  def find(id)
    @books.find {|book| book[:id] == id}
  end

  def add(title, author)
    id = @books.empty? ? 1 : @books.last[:id]+1

    @books << {
      id:,
      title:,
      author:,
      status: "Available"
    }

    puts "Added"
  end

  def delete(book)
    @books.delete(book)
    puts "Deleted"
  end

  def search(text)
    books = @books.filter {|book| book[:title].downcase.include?(text.downcase) || book[:author].downcase.include?(text.downcase)}

    rows = books.map do |book|
      [
        book[:id],
        book[:title],
        book[:author],
        book[:status]
      ]
    end

    puts Terminal::Table.new :rows => rows
  end
end

class Member
  def initialize
    @members = []

    create_members if @members.empty?
  end

  def create_members
    5.times do |i|
      @members << {
        id: i+1,
        name: Faker::Name.name,
        book_id: nil
      }
    end
  end

  def table
    rows = []

    @members.each do |member|
      rows << [
          member[:id], member[:name], member[:book_id]
      ]
    end

    puts Terminal::Table.new :rows => rows
  end

  def find(id)
    @members.find {|member| member[:id] == id}
  end

  def borrow(member, book)
    if !member[:book_id].nil? || book[:status] == "Not Available"
      puts "Failed"
      return
    end
    member[:book_id] = book[:id]
    book[:status] = "Not Available"
  end

  def return(member, book)
    if member[:book_id].nil? || book[:status] == "Available"
      puts "Failed"
      return
    end

    member[:book_id] = nil
    book[:status] = "Available"
  end
end

class Library
  def initialize
    @book = Book.new
    @member = Member.new
  end

  def main
    loop do
      @member.table
      print "Enter member ID: "
      member_id = gets.chomp.to_i
      puts

      member = @member.find(member_id)
      puts "Hello #{member[:name]}!"

      puts
      puts "1. Borrow a book"
      puts "2. Add a book"
      puts "3. Delete a book"
      puts "4. Search book"
      puts "5. Return a book"
      puts "0. Exit"

      print "Enter number of menu: "
      input_menu = gets.chomp.to_i
      puts

      case input_menu
      when 1
        @book.table

        print "Enter book ID to borrow: "
        book_id = gets.chomp.to_i

        book = @book.find(book_id)

        @member.borrow(member, book)
      when 2
        @book.table

        print "Title: "
        title = gets.chomp

        print "Author: "
        author = gets.chomp

        @book.add(title, author)
      when 3
        @book.table

        print "Enter Book ID to delete: "
        book_id = gets.chomp.to_i

        book = @book.find(book_id)

        @book.delete(book)
      when 4
        @book.table

        print "Search: "
        text = gets.chomp

        @book.search(text)
      when 5
        @book.table

        print "Enter Book ID to return: "
        book_id = gets.chomp.to_i

        book = @book.find(book_id)

        @member.return(member, book)
      when 0
        break
      else
        puts "Invalid!"
      end
    end
  end
end

library = Library.new
library.main