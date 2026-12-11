
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.naive_bayes import MultinomialNB
from sklearn.pipeline import make_pipeline

# Training data
messages = [
    "Congratulations you won a free prize",
    "Claim your free reward now",
    "Win money by clicking this link",
    "Get a free gift today",
    "Let's meet tomorrow",
    "Please send me the project report",
    "Are you coming to the office",
    "Your meeting is scheduled for Monday",
]

labels = [
    "Spam",
    "Spam",
    "Spam",
    "Spam",
    "Not Spam",
    "Not Spam",
    "Not Spam",
    "Not Spam",
]

# Create and train the model
model = make_pipeline(
    CountVectorizer(),
    MultinomialNB()
)

model.fit(messages, labels)

# Test with new messages
test_messages = [
    "You won a free gift",
    "Please send the report",
    "Claim your reward now"
]

predictions = model.predict(test_messages)

# Display results
for message, prediction in zip(test_messages, predictions):
    print("Message:", message)
    print("Prediction:", prediction)
    print("-" * 40)
