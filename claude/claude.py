
from fastapi import FastAPI, HTTPException
from fastapi.responses import StreamingResponse
from pydantic import BaseModel, Field
from anthropic import Anthropic, APIError
from dotenv import load_dotenv
import os
import json

# Load environment variables
load_dotenv()

# Initialize FastAPI
app = FastAPI(
    title="Claude AI Chatbot API",
    description="Streaming chatbot powered by Anthropic Claude",
    version="1.0.0"
)

# API Key
api_key = os.getenv("ANTHROPIC_API_KEY")

if not api_key:
    raise RuntimeError("ANTHROPIC_API_KEY is missing in .env file")

# Initialize Claude client
client = Anthropic(api_key=api_key)

# Model configuration
MODEL_NAME = "claude-sonnet-4-5"


# Request Model
class ChatRequest(BaseModel):
    message: str = Field(..., min_length=1, max_length=10000)
    max_tokens: int = Field(default=500, ge=1, le=4096)


# Response Model
class ChatResponse(BaseModel):
    response: str
    model: str
    input_tokens: int
    output_tokens: int


# Root endpoint
@app.get("/")
def root():
    return {
        "status": "success",
        "message": "Welcome to Claude AI Chatbot API"
    }


# Health endpoint
@app.get("/health")
def health():
    return {"status": "healthy"}


# Normal chatbot endpoint
@app.post("/chatbot", response_model=ChatResponse)
def chat(req: ChatRequest):

    try:
        response = client.messages.create(
            model=MODEL_NAME,
            max_tokens=req.max_tokens,
            messages=[
                {"role": "user", "content": req.message}
            ]
        )

        answer = "".join(
            block.text
            for block in response.content
            if block.type == "text"
        )

        return ChatResponse(
            response=answer,
            model=response.model,
            input_tokens=response.usage.input_tokens,
            output_tokens=response.usage.output_tokens
        )

    except APIError as e:
        raise HTTPException(
            status_code=502,
            detail=f"Claude API error: {str(e)}"
        )


# Streaming chatbot endpoint
@app.post("/chatbot/stream")
def chat_stream(req: ChatRequest):

    def generate():

        try:
            with client.messages.stream(
                model=MODEL_NAME,
                max_tokens=req.max_tokens,
                messages=[
                    {"role": "user", "content": req.message}
                ]
            ) as stream:

                for text in stream.text_stream:
                    yield f"data: {json.dumps({'text': text})}\n\n"

            yield "data: [DONE]\n\n"

        except Exception as e:
            yield f"data: {json.dumps({'error': str(e)})}\n\n"

    return StreamingResponse(
        generate(),
        media_type="text/event-stream"
    )
