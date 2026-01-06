import genanki
import random

# 1. 🎴 DEFINE MODEL (Note Type)
basic_model = genanki.Model(
    random.randrange(1 << 30, 1 << 31),  # Random unique ID
    "Basic Model",
    fields=[  # Your custom fields
        {"name": "Front"},
        {"name": "Back"},
        {"name": "Audio"},
        {"name": "Image"},
    ],
    templates=[  # How the flashcard looks
        {
            "name": "Card 1",
            "qfmt": "{{Front}}<br>{{Audio}}<br>{{Image}}",  # FRONT
            "afmt": '{{FrontSide}}<hr id="answer">{{Back}}',  # BACK
        },
    ],
)

# 2. 🗃️ CREATE DECK
my_deck = genanki.Deck(
    random.randrange(1 << 30, 1 << 31),  # Unique ID
    "Spanish::Basic Grammar",  # Deck name
)

# 3. 📝 CREATE FLASHCARDS
flashcards = [
    {
        "front": "The red book",
        "back": "El libro rojo",
        "audio": "audio_001.mp3",
        "image": "image_001.png",
    },
    {
        "front": "Where is the dog?",
        "back": "¿Dónde está el perro?",
        "audio": "audio_002.mp3",
        "image": "image_002.png",
    },
]

# 4. 🏷️ ADD NOTES TO DECK
for fc in flashcards:
    note = genanki.Note(
        model=basic_model,
        fields=[
            fc["front"],
            fc["back"],
            f"[sound:{fc['audio']}]",  # Anki syntax for audio
            f"<img src='{fc['image']}'>",  # Anki syntax for image
        ],
    )
    my_deck.add_note(note)

# 5. 📦 SAVE AS .apkg
media_files = ["audio_001.mp3", "audio_002.mp3", "image_001.png", "image_002.png"]

genanki.Package(my_deck, media_files).write_to_file("my_first_deck.apkg")

print("✅ Deck created! Look for: my_first_deck.apkg")
