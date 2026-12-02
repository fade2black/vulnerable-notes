Comment.delete_all
Note.delete_all
User.delete_all

admin = User.create!(username: "admin", password: "Sup3rS3cr3t!2026", email: "admin@vulnnotes.local",
                     bio: "I run this place.", admin: true)
alice = User.create!(username: "alice", password: "alice123", email: "alice@vulnnotes.local", bio: "Coffee lover.")
bob   = User.create!(username: "bob",   password: "bob123",   email: "bob@vulnnotes.local",   bio: "Hiker.")

admin.notes.create!(title: "Server credentials", public: false,
                    body: "Backup server root password: hunter2\nFLAG{idor_private_admin_note}")
admin.notes.create!(title: "Welcome everyone!", public: true,
                    body: "Thanks for joining Vulnerable Notes. Be nice in the comments.")
alice.notes.create!(title: "Diary", public: false, body: "Dear diary, today I learned Rails.")
alice_pub = alice.notes.create!(title: "Favourite recipes", public: true, body: "Pancakes: flour, eggs, milk.")
bob.notes.create!(title: "Hiking plans", public: true, body: "Next weekend: the big mountain.")
bob.notes.create!(title: "Gift ideas for Alice", public: false, body: "A new coffee grinder.")

alice_pub.comments.create!(user: bob, body: "These look <b>great</b>!")

puts "Seeded #{User.count} users, #{Note.count} notes, #{Comment.count} comments."
