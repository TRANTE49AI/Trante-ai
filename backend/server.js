import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import OpenAI from 'openai';

const app = express();
app.use(cors({ origin: process.env.ALLOWED_ORIGIN || '*' }));
app.use(express.json({ limit: '1mb' }));

app.get('/health', (_req, res) => res.json({ ok: true, service: 'TRANTE AI' }));

app.post('/api/prompt-engineer', async (req, res) => {
  try {
    const prompt = String(req.body?.prompt || '').trim();
    if (!prompt) return res.status(400).json({ error: 'يرجى كتابة وصف الفكرة أولاً.' });
    if (!process.env.OPENAI_API_KEY) {
      return res.status(503).json({ error: 'الخادم غير مجهز بمفتاح OpenAI API.' });
    }
    const client = new OpenAI({ apiKey: process.env.OPENAI_API_KEY });
    const response = await client.responses.create({
      model: process.env.OPENAI_MODEL || 'gpt-6.3-astra',
      instructions: 'أنت مهندس برومبتات إبداعي في TRANTE AI. حسّن طلب المستخدم إلى برومبت واضح ومفصل واحترافي. أجب باللغة العربية ما لم يطلب المستخدم لغة أخرى.',
      input: prompt,
    });
    res.json({ result: response.output_text || 'لم يتم إنشاء نتيجة نصية.' });
  } catch (error) {
    console.error('Prompt engineering request failed:', error?.message || error);
    res.status(500).json({ error: 'حدث خطأ أثناء معالجة الطلب. حاول لاحقاً.' });
  }
});

const port = Number(process.env.PORT || 8080);
app.listen(port, () => console.log(`TRANTE AI backend listening on ${port}`));
