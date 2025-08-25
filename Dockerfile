FROM --platform=linux/amd64 ubuntu:22.04

# Install build tools
RUN apt-get update && apt-get install -y \
    nasm \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy source files
COPY . .

# Build the server
RUN make

# Expose port 3000
EXPOSE 3000

# Run the server
CMD ["./server"]
