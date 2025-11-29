# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Generate View Component

`./bin/rails generate view_component:component ${Component Name} ${Component props ...}`

## ERB Format

To see format violations

`erb-format app/**/*.html.erb`

To format the ERB files run

`erb-format app/**/*.html.erb --write`

## Ruby Format

`./bin/rubocop`