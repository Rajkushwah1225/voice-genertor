# Voice Generator App
Ruby - 3.2.2
Rails - "8.0.4"
## Overview
A Ruby on Rails application that converts text input to audio using ElevenLabs API, stores audio on Cloudinary, and displays the history of requests with a simple frontend.

## Features
- API endpoint: `/generate_voice` (POST)
- Background job processing using ActiveJob + Sidekiq
- Cloud storage for generated audio (Cloudinary)
- Simple frontend to enter text, show status, and play audio
- RSpec tests for models, API, and jobs

## Design Decisions
1. **Models**
   - `VoiceRequest` to store text input, status, audio URL, and error messages.
   - Enum used for `status`: `pending`, `processing`, `completed`, `failed`.

2. **API & Controller**
   - Used a single controller `VoiceRequestsController` with JSON response.
   - Params handled using `params[:text]` for simplicity.

3. **Background Jobs**
   - `VoiceGenerationJob` handles ElevenLabs API calls and uploads to Cloudinary.
   - Errors are caught and logged, with status updated to `failed`.

4. **Frontend**
   - Simple Rails ERB frontend using Bootstrap for styling.
   - Shows input form, generation status, audio player, and history list.

5. **Testing**
   - RSpec tests for models, controllers, jobs.
   - External API calls mocked to avoid hitting real ElevenLabs API during tests.

## Setup Instructions
1. Clone the repo: `git clone https://github.com/Rajkushwah1225/voice-genertor.git`
2. Install dependencies: `bundle install`
3. Set environment variables for ElevenLabs API key and Cloudinary credentials
4. Run migrations: `rails db:migrate`
5. Start Sidekiq: `bundle exec sidekiq`
6. Run Rails server: `rails s`

## API Example
```bash
POST /generate_voice
Params: { text: "Hello World" }
Response: { audio_url: "https://..." }
