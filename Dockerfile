FROM ruby:3.2

# Instala dependencias del sistema
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libpq-dev \
  nodejs \
  yarn \
  curl

# Crea directorio de trabajo
WORKDIR /app

# Copia Gemfile y Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Instala gems
RUN bundle install

# Copia el resto del código
COPY . .

# Precompila assets (si usas sprockets o webpacker)
RUN bundle exec rake assets:precompile

# Expone el puerto Rails
EXPOSE 3000

# Comando de arranque
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]

