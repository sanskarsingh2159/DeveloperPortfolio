# API Integration and JSON Processing

## 1. Introduction

In this task, I explored REST APIs and JSON data processing using Linux command-line tools. I used curl to send HTTP requests and jq to process and filter JSON responses.

## 2. GitHub REST API

**API Endpoint:**

`https://api.github.com/users/sanskarsingh2159`

I used the GitHub REST API to retrieve my public GitHub profile information.

The response contains information such as:
- GitHub username
- Name
- Public repositories
- Followers and following
- Account creation date
- Profile URL

The response was saved in `github_profile.json`.

## 3. JSONPlaceholder API

**API Endpoint:**

`https://jsonplaceholder.typicode.com/posts`

I used JSONPlaceholder, a free fake REST API, to retrieve sample post data.

The API returned 100 sample posts in JSON format. Each post contains:
- User ID
- Post ID
- Title
- Body

The response was saved in `sample_posts.json`.

## 4. Tools Used

### curl

curl is a command-line tool used to transfer data from servers using URLs and different network protocols. I used it to send GET requests to both APIs and download JSON responses.

### jq

jq is a command-line JSON processor. I used it to:
- Extract selected GitHub profile fields.
- Display the first five sample posts.
- Count the total number of posts.
- Filter posts using user ID.
- Extract post titles.

## 5. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.
- **500 Internal Server Error:** The server encountered an unexpected problem.

## 6. Conclusion

This task helped me understand how REST APIs work, how to retrieve online data using curl, and how to process JSON responses using jq. I gained practical experience working with real GitHub profile data and sample API responses.
