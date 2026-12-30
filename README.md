Blog App — Iteration 1

Course compatibility version. Use only on localhost in an isolated development environment. Ruby 2.7.4 and Rails 4.2.11.3 are legacy versions. The SQLite development headers and a Ruby build toolchain are required.

    gem install bundler -v 1.17.3
    bundle _1.17.3_ install
    bundle _1.17.3_ exec rake db:migrate
    bundle _1.17.3_ exec rake test
    bundle _1.17.3_ exec rails server -b 127.0.0.1

Open http://localhost:3000/posts and add a post. Enter its ID on the new comment form at /comments/new.
