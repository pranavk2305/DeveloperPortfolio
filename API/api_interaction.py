import requests

# API endpoints
github_url = "https://api.github.com/users/pranavk2305"
posts_url = "https://jsonplaceholder.typicode.com/posts"

try:
    # Fetch GitHub profile
    github_response = requests.get(github_url, timeout=10)
    github_response.raise_for_status()
    github_data = github_response.json()

    # Fetch JSONPlaceholder posts
    posts_response = requests.get(posts_url, timeout=10)
    posts_response.raise_for_status()
    posts = posts_response.json()

    # Display GitHub profile
    print("===== GitHub Profile =====")
    print("Name:", github_data.get("name"))
    print("Username:", github_data.get("login"))
    print("Public Repositories:", github_data.get("public_repos"))
    print("Followers:", github_data.get("followers"))

    # Display API post information
    print("\n===== JSONPlaceholder API =====")
    print("Total Posts:", len(posts))

    if posts:
        print("First Post Title:", posts[0].get("title"))

except requests.exceptions.RequestException as error:
    print("API request failed:", error)
