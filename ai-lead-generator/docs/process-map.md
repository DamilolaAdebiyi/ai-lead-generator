# Process map: handling a property enquiry

> **Draft.** The "before" steps are a typical starting point. Confirm each one, and its timing, with a real agency before relying on it.

## Before

```mermaid
flowchart TD
    A([Customer sends an enquiry]) --> B[Staff member notices it]
    B --> C[Types the details into Excel]
    C --> D{Already in the sheet?}
    D -->|Not checked| E[Duplicate row]
    D -->|Checked by eye| F[Decides who seems serious]
    E --> F
    F --> G[Writes a reply from scratch]
    G --> H([Customer gets a reply])
    classDef pain fill:#fde2dd,stroke:#b3402e,color:#3b120b
    class B,C,E,G pain
```

Red steps are slow, repeated or easy to get wrong.

## After

```mermaid
flowchart TD
    A([Customer sends the web form]) --> B[Details checked and tidied]
    B --> C[(Saved to the database)]
    C --> D{Seen before?}
    D -->|Yes| E[Count updated, repeat alert sent]
    D -->|No| F[Claude scores the lead and drafts a reply]
    F --> G[Team gets a Telegram alert]
    G --> H[Staff member checks and edits the reply]
    H --> I([Customer gets a reply on WhatsApp])
    classDef auto fill:#dcefe5,stroke:#1f5c43,color:#0f2e21
    classDef human fill:#fff1cc,stroke:#9a6b00,color:#3d2b00
    class B,C,E,F,G auto
    class H human
```

Green steps are automatic. The yellow step stays with a person, because a wrong price or promise could cost the agency a client.

## What changed

| Step | Before | After | How to measure it |
|---|---|---|---|
| Recording a lead | Typed by hand | Automatic | Time 10 entries by hand |
| Duplicates | Found by eye, or missed | Merged by phone or email | `duplicates_merged` in `database/results.sql` |
| Priority | Gut feeling | Score with a written reason | Compare 20 scores with an agent's own view |
| Team finds out | When someone checks | Telegram alert | `median_seconds_to_alert` in `database/results.sql` |
| First reply | Written from scratch | Draft ready to check | Time 10 replies each way |
