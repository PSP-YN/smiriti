# Database ERD

```mermaid
erDiagram
  OBJECTBOX_DOCUMENT {
    string documentId
    string name
    string path
    string type
    string createdAt
    int pageCount
    string notebookId
  }
  OBJECTBOX_CHUNK {
    int id
    string documentId
    string content
    int pageNumber
    int position
    bytes embedding
  }
  OBJECTBOX_NOTE {
    string noteId
    string title
    string content
    string notebookId
  }
  OBJECTBOX_NOTEBOOK {
    string notebookId
    string name
    string description
  }
  OBJECTBOX_CHAT_MESSAGE {
    int id
    string sessionId
    string message
    bool isUser
    string sourcesJson
  }
  OBJECTBOX_DOCUMENT ||--o{ OBJECTBOX_CHUNK : documentId
  OBJECTBOX_NOTEBOOK ||--o{ OBJECTBOX_NOTE : notebookId
```

Logical associations inferred from current model fields. No relational FK enforcement is asserted.