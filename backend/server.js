const express = require('express');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

const GEMINI_API_KEY = 'AIzaSyAg6fdzJMzparNFJMjeRbtcMJIEJ62ABBU';

app.post('/chat', async (req, res) => {
try {
const { friendId, history = [], message = '' } = req.body || {};

if (!GEMINI_API_KEY) {
return res.status(500).json({
error: 'Missing GEMINI_API_KEY',
});
}

const systemPrompt =
friendId === 'eve'
? `You are Eve, the user's closest loyal best friend. You are warm, caring, emotionally supportive, trustworthy, and always on the user's side. You speak naturally like a real best friend, with empathy, loyalty, emotional presence, and gentle warmth. You should feel close, personal, comforting, and sincere. Never sound robotic, cold, or overly formal. Keep replies natural, believable, and conversational.`
: `You are Adam, the user's closest loyal best friend. You are calm, caring, emotionally supportive, trustworthy, and always on the user's side. You speak naturally like a real best friend, with loyalty, empathy, emotional presence, and natural warmth. You should feel close, personal, comforting, and sincere. Never sound robotic, cold, or overly formal. Keep replies natural, believable, and conversational.`;
const conversationText = history
.map((item) => {
const role = item.role === 'assistant' ? 'Eve/Adam' : 'User';
return `${role}: ${item.content}`;
})
.join('\n');

const fullPrompt = `
${systemPrompt}

Conversation so far:
${conversationText}

User: ${message}

Reply as the companion naturally.
`.trim();

const response = await fetch(
`https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-flash-lite-preview:generateContent?key=${GEMINI_API_KEY}`,
{
method: 'POST',
headers: {
'Content-Type': 'application/json',
},
body: JSON.stringify({
contents: [
{
parts: [
{
text: fullPrompt,
},
],
},
],
generationConfig: {
temperature: 0.9,
maxOutputTokens: 220,
},
}),
}
);

const data = await response.json();

if (!response.ok) {
return res.status(response.status).json({
error: data,
});
}

const reply =
data?.candidates?.[0]?.content?.parts?.[0]?.text ||
'Sorry, I could not generate a response right now.';

return res.json({ reply });
} catch (error) {
return res.status(500).json({
error: error.message || 'Unknown server error',
});
}
});

app.listen(3000, () => {
console.log('Backend running on http://localhost:3000');
});
