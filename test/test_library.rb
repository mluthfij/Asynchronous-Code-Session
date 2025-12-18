require 'minitest/autorun'
require 'faker'

class TestLibrary < Minitest::Test

  def setup
    @books = []
  end
  
  def test_add_book
    id = @books.empty? ? 1 : @books.last[:id]+1

    @books << {
      id:,
      title: "Hello world",
      author: "Luthfi",
      status: "Available"
    }

    assert_equal 1, @books.size
  end
  
  def test_delete_book
    id = @books.empty? ? 1 : @books.last[:id]+1

    @books << {
      id:,
      title: "Hello world",
      author: "Luthfi",
      status: "Available"
    }

    @books.delete({
      id: 1,
      title: "Hello world",
      author: "Luthfi",
      status: "Available"
    })

    assert_equal 0, @books.size
  end

  def test_borrow
    book = {
      id: 5,
      title: "Hello world",
      author: "Luthfi",
      status: "Available"
    }
    member = {
      id: 2,
      name: "upi",
      book_id: nil
    }

    if !member[:book_id].nil? || book[:status] == "Not Available"
      puts "Failed"
      return
    end

    member[:book_id] = book[:id]
    book[:status] = "Not Available"

    assert_equal 5, member[:book_id]
    assert_equal "Not Available", book[:status]
  end

  def test_return
    book = {
      id: 5,
      title: "Hello world",
      author: "Luthfi",
      status: "Not Available"
    }
    member = {
      id: 2,
      name: "upi",
      book_id: 5
    }

    if member[:book_id].nil? || book[:status] == "Available"
      puts "Failed"
      return
    end

    member[:book_id] = nil
    book[:status] = "Available"

    assert_equal nil, member[:book_id]
    assert_equal "Available", book[:status]
  end

  def test_search
    id = @books.empty? ? 1 : @books.last[:id]+1

    @books << {
      id:,
      title: "Hello world",
      author: "Luthfi",
      status: "Available"
    }

    4.times do |i|
      @books << {
        id: i+1,
        title: Faker::Book.title,
        author: Faker::Book.author,
        status: "Available"
      }
    end

    text = 'Luthfi'

    books = @books.filter {|book| book[:title].downcase.include?(text.downcase) || book[:author].downcase.include?(text.downcase)}

    assert_equal 1, books.size

    text = 'hello world'

    books = @books.filter {|book| book[:title].downcase.include?(text.downcase) || book[:author].downcase.include?(text.downcase)}

    assert_equal 1, books.size
  end
end