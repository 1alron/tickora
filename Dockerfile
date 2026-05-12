FROM ruby:3.2.4-alpine3.18

RUN apk add --no-cache nodejs npm build-base git vips libpq-dev postgresql-client tzdata less

ENV APP_PATH=/usr/src
WORKDIR $APP_PATH

COPY Gemfile* $APP_PATH/
RUN bundle install -j4

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]