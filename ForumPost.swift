import SwiftUI

struct ForumPost: Identifiable {
    let id = UUID()
    let author: String
    let content: String
    var replies: [String]
    var upvotes: Int
}

struct ForumView: View {
    @State private var posts: [ForumPost] = [
        ForumPost(author: "Alice", content: "How do you improve your sleep quality?", replies: ["Try a consistent schedule.", "Use blackout curtains."], upvotes: 5),
        ForumPost(author: "Bob", content: "What's the best bedtime routine?", replies: ["Meditation before bed works."], upvotes: 3),
        ForumPost(author: "Charlie", content: "Any tips for falling asleep faster?", replies: ["Avoid screens 30 mins before bed.", "Warm shower helps."], upvotes: 4),
        ForumPost(author: "Dana", content: "Does caffeine affect deep sleep?", replies: ["Yes, avoid after 2 PM."], upvotes: 2)
    ]
    
    @State private var newPostContent: String = ""
    @State private var replyTexts: [UUID: String] = [:]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(posts.indices, id: \.self) { index in
                        VStack(alignment: .leading, spacing: 12) {
                            // Post header
                            HStack {
                                Text(posts[index].author)
                                    .font(.headline)
                                    .foregroundColor(.purple)
                                Spacer()
                                Button(action: {
                                    posts[index].upvotes += 1
                                }) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "hand.thumbsup.fill")
                                        Text("\(posts[index].upvotes)")
                                    }
                                    .padding(6)
                                    .background(Color.purple.opacity(0.1))
                                    .cornerRadius(8)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                            
                            Text(posts[index].content)
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            // Replies
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(posts[index].replies, id: \.self) { reply in
                                    Text("💬 \(reply)")
                                        .padding(8)
                                        .background(Color.gray.opacity(0.1))
                                        .cornerRadius(8)
                                        .font(.subheadline)
                                }
                                
                                // Reply input
                                HStack {
                                    TextField("Type a reply...", text: Binding(
                                        get: { replyTexts[posts[index].id] ?? "" },
                                        set: { replyTexts[posts[index].id] = $0 }
                                    ))
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    
                                    Button(action: {
                                        if let reply = replyTexts[posts[index].id], !reply.isEmpty {
                                            posts[index].replies.append(reply)
                                            replyTexts[posts[index].id] = ""
                                        }
                                    }) {
                                        Text("Reply")
                                            .bold()
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(Color.blue)
                                            .foregroundColor(.white)
                                            .cornerRadius(12)
                                    }
                                }
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
                    }
                    
                    // New Post Section
                    VStack(spacing: 12) {
                        TextField("What's on your mind?", text: $newPostContent)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal)
                        
                        Button(action: {
                            guard !newPostContent.isEmpty else { return }
                            posts.append(ForumPost(author: "You", content: newPostContent, replies: [], upvotes: 0))
                            newPostContent = ""
                        }) {
                            Text("Add Post")
                                .bold()
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(16)
                                .padding(.horizontal)
                        }
                    }
                    .padding(.top, 20)
                }
                .padding()
            }
            .navigationTitle("Forum")
            .background(Color(.systemGray6).ignoresSafeArea())
        }
    }
}

#Preview {
    ForumView()
}
