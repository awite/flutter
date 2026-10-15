FROM cirrusci/flutter:latest

WORKDIR /app

# Suppress root warning
ENV FLUTTER_SUPPRESS_FLUTTER_ROOT_WARNING=true

# Enable Web
RUN flutter config --enable-web

# Copy pubspec files
COPY myapp/pubspec.* ./

# Get dependencies
RUN flutter pub get

# Copy project
COPY myapp/ .

# Build Web (tidak perlu Gradle)
RUN flutter build web --release

# Output
CMD ["ls", "-lR", "build/web"]
