# 📝 Flutter To-Do App (BLoC)

A simple To-Do list app built using **Flutter** and **BLoC (Business Logic Component)** pattern.  
The app allows users to add and delete tasks in a seameless way using Icons for deleting and a textfield with a button for adding.

---

## 📁 Project Structure

```
lib/
│
├── main.dart
│
└── features/
    └── todo/
        ├── bloc/
        │   ├── todo_bloc_bloc.dart
        │   ├── todo_bloc_event.dart
        │   └── todo_bloc_state.dart
        │
        └── screen/
            └── todo_screen.dart
```

### 🧱 Explanation

- **`flow of events`** → when the user presses the (add) button, it triggers the (AddBlocEvent) and then in the TodoBlocBloc it adds the textField controller's value to the list of strings named (tasks), and clears the controller, after that, it emits the update state, and then in the screen file, it checks that the state is in update state, and then it adds a listile in the ListView.builder, and the delete works in the same way, a DeleteBlocEvent is triggered when the cancel icon is pressed, and then in TodoBlocBloc it sees it and emits an UpdateState and deletes the index that has the tile that we desire to remove

- **`main.dart`** → Entry point of the Flutter app.  
- **`bloc/`** → Contains the logic for managing tasks and app state.  
  - `todo_bloc_bloc.dart` → Core bloc handling events and emitting states.  
  - `todo_bloc_event.dart` → Defines all possible events (Add, Delete, Toggle).  
  - `todo_bloc_state.dart` → Contains the app’s states (e.g., `UpdateState`).  
- **`screen/`** → Contains the UI files such as `todo_screen.dart`.

---

## ⚙️ Features
- Add new tasks easily using the text field and button.  
- Delete tasks with one tap.  
- Reactive UI with Flutter BLoC state management.  

---

## 🧩 Tech Stack
- **Flutter** (UI framework)  
- **flutter_bloc** (state management)  
- **Dart** (programming language)

---

## 📸 Screenshots
<img width="415" height="873" alt="image" src="https://github.com/user-attachments/assets/5297f0cf-bab6-47c7-8466-157c22fb24e9" />

<img width="423" height="920" alt="image" src="https://github.com/user-attachments/assets/11744b3a-e468-4eba-915a-b5856a6e5d40" />

<img width="411" height="870" alt="image" src="https://github.com/user-attachments/assets/5a9e02ef-5a79-4660-a0f1-a4e378392f75" />

<img width="414" height="921" alt="image" src="https://github.com/user-attachments/assets/c862f782-6492-4471-8669-ddc41fe81f13" />

<img width="411" height="872" alt="image" src="https://github.com/user-attachments/assets/207e3b68-6bef-47ed-ad4f-a25be851dac5" />

<img width="411" height="866" alt="image" src="https://github.com/user-attachments/assets/769a4743-72c3-47a8-b843-35928f698734" />


## 🎥 Demo Video


https://github.com/user-attachments/assets/166476b9-973e-4362-8b4a-37545c7a7139





---

## 🧠 Author
**Omar Alharbi**  
