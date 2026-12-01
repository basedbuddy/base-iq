<p align="center">
  <img src="assets/base-banner.png" alt="All Roads Lead to Base" width="100%">
</p>

<h1 align="center">🟦 Base IQ</h1>

<p align="center">
  <b>How much do you really know about Base?</b><br>
  A free, replayable trivia game on Base. Sign in with X, climb the leaderboard, flex your score.
</p>

<p align="center">
  <a href="https://basedbuddy.dev/offchain/base-iq"><b>▶ Play Base IQ</b></a>
  &nbsp;·&nbsp;
  <a href="https://x.com/Based_Buddy">@Based_Buddy</a>
  &nbsp;·&nbsp;
  <a href="https://basedbuddy.dev">basedbuddy.dev</a>
</p>

<p align="center">
  <img src="assets/share-card.png" alt="Base IQ share card" width="70%">
</p>

## What is it?

Base IQ is a trivia game about Base: its history, tech, wallets, builders and culture. Every round is server scored, every score lands on one public leaderboard, and every finished round makes a share card you can post on X.

No wallet. No fees. Just your X account and what you know. 🟦

## Two ways to play

**Base IQ (endless)**
You get 3 lives and the questions keep getting harder. A wrong answer or a timeout costs a life. Play until you run out or you know it all.

* 🟦 **Base Rookie**: questions 1 to 12, easy, 15 seconds each, 100 base points
* 🟦 **Base Bro**: questions 13 to 25, medium, 12 seconds each, 200 base points
* 🟦 **Based**: question 26 and up, hard, 10 seconds each, 300 base points

Answer fast for a speed bonus of up to 50 percent on top of the base points.

**Daily Challenge**
Ten questions, the same for everyone, new every day. Four medium, then six hard. No lives, no second tries. One attempt per player per day, and it resets at midnight Central.

## Leaderboard

One board, top 100. It ranks players by their best Base IQ score, then by average answer time as the tiebreaker, then by Daily score. Your row is highlighted in blue so you can find yourself fast.

## Built with

* Next.js on Vercel
* Supabase (Auth with X OAuth 2.0, Postgres)
* Server side scoring, so answers and timing never touch the client
* `next/og` for the dynamic share cards

Built with v0 and shipped on Base Buddy time. 🚀

## What is in this repo

* `schema.sql`: the database tables, indexes and security setup
* `questions.sample.json`: a small sample of the question format
* `assets/`: banner and share card

The full question bank stays private on purpose. The leaderboard only means something if nobody can read the answer key first.

## Question format

```json
{
  "id": "q001",
  "category": "History",
  "difficulty": "easy",
  "question": "In what year did Base open to the public?",
  "options": ["2023", "2021", "2022", "2024"],
  "answer": 0,
  "explanation": "Base mainnet opened to everyone on August 9, 2023."
}
```

Options are shuffled on the server for every question.

## Privacy

Base IQ only stores your X handle, your avatar and your scores. Read the [Terms](https://basedbuddy.dev/terms) and [Privacy Policy](https://basedbuddy.dev/privacy).

## Play it

<p align="center">
  <a href="https://basedbuddy.dev/offchain/base-iq"><b>basedbuddy.dev/offchain/base-iq</b></a>
</p>

<p align="center">
  <b>All Roads Lead to Base 🟦</b>
</p>
