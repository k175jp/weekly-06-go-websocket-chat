FROM golang:1.23-alpine

WORKDIR /app

# Install git for dependency management
RUN apk add --no-cache git

COPY go.mod go.sum* ./
RUN go mod download

COPY . .

# Run the application
CMD ["go", "run", "main.go"]
