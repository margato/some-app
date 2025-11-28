FROM golang:1.25-alpine AS builder
WORKDIR /src
RUN apk add --no-cache git
COPY . .
RUN go build -o /app/server

FROM alpine:3.19
RUN apk add --no-cache ca-certificates
COPY --from=builder /app/server /server
EXPOSE 8080
ENTRYPOINT ["/server"]
