
import streamlit as st
import os
from PIL import Image
from io import BytesIO
from google import genai

# ---------------- PAGE CONFIG ----------------

st.set_page_config(
    page_title="Gemini AI Image Analyzer",
    page_icon="🧠",
    layout="wide"
)

# ---------------- API CONFIG ----------------

api_key = st.secrets.get(
    "GEMINI_API_KEY",
    os.getenv("GEMINI_API_KEY", "")
)

MODEL = "gemini-3.8-flash"

# ---------------- GEMINI FUNCTION ----------------

def get_gemini_response(prompt, image):

    client = genai.Client(api_key=api_key)

    if not prompt.strip():
        prompt = "Describe this image in detail."

    response = client.models.generate_content(
        model=MODEL,
        contents=[prompt, image]
    )

    return response.text

# ---------------- CUSTOM CSS ----------------

st.markdown("""
<style>
.main {
    background-color: #f8fafc;
}
.title {
    text-align: center;
    font-size: 38px;
    font-weight: bold;
    color: #6366f1;
}
.subtitle {
    text-align: center;
    color: gray;
    font-size: 17px;
}
.stButton button {
    width: 100%;
    background: linear-gradient(90deg,#6366f1,#9333ea);
    color: white;
    border-radius: 10px;
    border: none;
    padding: 12px;
    font-weight: bold;
}
</style>
""", unsafe_allow_html=True)

# ---------------- APPLICATION UI ----------------

st.markdown(
    '<div class="title">🧠 Gemini AI Image Analyzer</div>',
    unsafe_allow_html=True
)

st.markdown(
    '<div class="subtitle">Upload an image and ask Gemini AI anything about it.</div>',
    unsafe_allow_html=True
)

st.divider()

col1, col2 = st.columns([1, 1], gap="large")

with col1:

    st.subheader("📤 Upload Image")

    uploaded_file = st.file_uploader(
        "Choose an image",
        type=["jpg", "jpeg", "png"]
    )

    image = None

    if uploaded_file is not None:

        image = Image.open(uploaded_file)

        st.image(
            image,
            caption="Uploaded Image",
            use_container_width=True
        )

with col2:

    st.subheader("💬 Ask Gemini AI")

    prompt = st.text_area(
        "Enter your prompt",
        placeholder="Explain this image in detail...",
        height=150
    )

    analyze = st.button("🚀 Analyze Image")

    if analyze:

        if not api_key:
            st.error("Please configure your Gemini API key.")

        elif image is None:
            st.warning("Please upload an image first.")

        else:

            with st.spinner("Gemini AI is analyzing your image..."):

                try:

                    response = get_gemini_response(
                        prompt,
                        image
                    )

                    st.success("Analysis completed!")

                    st.subheader("🤖 Gemini AI Response")

                    st.markdown(response)

                except Exception as e:

                    st.error(f"Error: {e}")

st.divider()

st.caption("Powered by Google Gemini AI | Built with Streamlit")
