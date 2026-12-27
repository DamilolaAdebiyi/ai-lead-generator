# AI Lead Generator

An n8n workflow that saves website enquiries, scores how serious each one is, drafts a reply and alerts the sales team on Telegram.

![The workflow in n8n](images/workflow.png)

**[Watch the demo video] COMING SOON** · [Process map](docs/process-map.md) · [Staff guide](docs/user-guide.md)

## The problem

Property enquiries often get typed into spreadsheets by hand. Duplicates pile up, serious buyers wait alongside casual ones, and every reply is written from scratch.

My first version sent leads to Excel and has been used by a few real estate agencies. This is the rebuild, with a proper database and error handling.

## How it works

1. The website form sends the enquiry to an n8n webhook.
2. The workflow checks the details and puts phone numbers into one format.
3. It saves the lead to Postgres. A repeat enquiry updates the existing record.
4. Claude scores the lead from 0 to 100, gives a reason and drafts a reply.
5. The team gets a Telegram alert with a link that opens WhatsApp with the draft typed in.
6. A staff member checks the draft and sends it.

## When something goes wrong

| Problem | What happens |
|---|---|
| Missing name or contact details | The form gets a clear error message |
| Claude is down or gives a bad answer | It retries, then simple rules score the lead |
| The database is down | It retries, then the lead goes to Telegram to be added by hand |
| Another step fails | The team gets an error alert naming the step |
| Bots fill in the form | A hidden field catches simple ones |

**Known limit:** if Telegram itself is down, no alert can arrive. The lead stays in the database with an empty `alerted_at`.

## Results

| Measure | Result |
|---|---|
| Test enquiries sent | 20 |
| Duplicates merged | 4 |
| Median time from form to alert | 8 seconds |
| Scores that matched a person's view | 20 of 20 |

Counted with [`database/results.sql`](database/results.sql), using made-up test leads.

## Set it up

You need n8n, a Postgres database (Supabase works), a Telegram bot and a Claude API key.

1. **Database:** run [`database/schema.sql`](database/schema.sql).
2. **Import:** in n8n, create a workflow, open the **⋯** menu, choose **Import**, then the file option, and pick [`workflow/lead-generator.json`](workflow/lead-generator.json).
3. **Telegram:** create a bot with [@BotFather](https://t.me/BotFather) and send it a message. Open `https://api.telegram.org/bot<YOUR_TOKEN>/getUpdates` and copy the `chat` `id`.
4. **Credentials:** add yours to the Postgres, Telegram and **Ask Claude** nodes.
5. **Settings:** fill in the **Settings** node. Put the same chat ID in **Alert: workflow error**.
6. **Go live:** publish or activate the workflow, then send an enquiry from [`demo/form.html`](demo/form.html).

To use it for another business, copy the workflow, change **Settings** and give the webhook a new path.

**Supabase tip:** use the *Session pooler* details from the **Connect** button. If n8n reports a self-signed certificate, turn on **Ignore SSL Issues** in the Postgres credential. The connection stays encrypted, but n8n no longer checks the server's identity.

## Built with

n8n, JavaScript, Claude API, PostgreSQL, Telegram Bot API

## Contact

Damilola Adebiyi · [GitHub](https://github.com/DamilolaAdebiyi) · daminife14@gmail.com
