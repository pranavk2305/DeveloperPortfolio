import json

# Load GitHub profile data
with open("API/github_profile.json", "r") as file:
    github_data = json.load(file)

# Load JSONPlaceholder posts
with open("API/sample_posts.json", "r") as file:
    posts = json.load(file)

# Display GitHub profile information
print("===== GitHub Profile =====")
print("Name:", github_data.get("name"))
print("Username:", github_data.get("login"))
print("Public Repositories:", github_data.get("public_repos"))
print("Followers:", github_data.get("followers"))

# Display API post information
print("\n===== JSONPlaceholder API =====")
print("Total Posts:", len(posts))
print("First Post Title:", posts[0].get("title"))
