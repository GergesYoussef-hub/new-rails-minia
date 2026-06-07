users = {
  alice: { name: "Alice", email: "alice@example.com" },
  bob: { name: "Bob", email: "bob@example.com" },
  carol: { name: "Carol", email: "carol@example.com" }
}

users = users.transform_values do |attributes|
  User.find_or_create_by!(email: attributes[:email]) do |user|
    user.name = attributes[:name]
  end
end

posts = {
  first: { title: "First Post", body: "An example post created by Alice.", creator: users[:alice] },
  second: { title: "Second Post", body: "Another example post created by Bob.", creator: users[:bob] }
}

posts = posts.transform_values do |attributes|
  Post.find_or_create_by!(title: attributes[:title]) do |post|
    post.body = attributes[:body]
    post.creator = attributes[:creator]
  end
end

posts[:first].editors = [users[:bob], users[:carol]]
posts[:second].editors = [users[:alice]]
