# Blog · Iteration 1

A Ruby on Rails application with separate Post and Comment scaffolds and SQLite storage. Each comment belongs to one post. Deleting a post also removes its comments.

## Run locally

Use Ruby 3.3.8 with Bundler (tested with 2.6.7). On Windows use RubyInstaller with Devkit or WSL. Extract the archive and open a terminal inside the blog directory containing Gemfile.

    bundle install
    bundle exec rails db:migrate
    bundle exec rails server

Open http://localhost:3000/posts and create a post. Note the number shown beside Post #. Open http://localhost:3000/comments, choose New comment, enter that number in Post and type your comment. Use the Show links to edit or delete an entry. Data stays in the local SQLite database between restarts. Stop the server with Ctrl+C.

## Verify

    bundle exec rails routes
    bundle exec rails test

The application has no sign-in or permissions. Use it locally for coursework. The repository excludes local databases, logs and secret keys.

## Publish the source

Create an empty public GitHub repository named blog. From the extracted project folder, replace YOUR_USERNAME below with your GitHub username. The archive already contains the initial Git commit. Push only after reviewing the files.

    git status
    git remote add origin https://github.com/YOUR_USERNAME/blog.git
    git push -u origin main
