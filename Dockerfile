FROM golang:1.22 AS build
WORKDIR /app
COPY . .
RUN go build -o /payments ./src

FROM gcr.io/distroless/base
COPY --from=build /payments /payments
ENTRYPOINT ["/payments"]
