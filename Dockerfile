# --- build stage: mix release (MIX_ENV=prod) ---
FROM hexpm/elixir:1.18.4-erlang-27.3.4.2-debian-bookworm-20250630-slim AS build
ENV MIX_ENV=prod
WORKDIR /app

# hex/rebar bundled in hexpm image; refresh (newer OTP passes hex.pm TLS)
RUN mix local.hex --force && mix local.rebar --force

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile

COPY lib lib
RUN mix release

# --- runtime stage: debian-slim (glibc, trusted), release only ---
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
      libstdc++6 openssl libncurses6 locales ca-certificates && \
    rm -rf /var/lib/apt/lists/*
WORKDIR /app
ENV MIX_ENV=prod PORT=8080 LANG=C.UTF-8
COPY --from=build /app/_build/prod/rel/elixir_release ./
EXPOSE 8080
CMD ["bin/elixir_release", "start"]
