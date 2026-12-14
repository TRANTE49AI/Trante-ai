import "dotenv/config";
import express from "express";
import cors from "cors";
import OpenAI from "openai";

const app = express();
app.use(cors());
app.use(express.json({ limit: "1mb" }));

const port = Number(process.env.PORT || 8080);
const apiKey = process.env.OPENAI_API_KEY;
const client = apiKey ? new OpenAI({ apiKey }) : null;

app.get("/health", (_req, res) => res.json({ ok: true, service: "TRANTE AI" }));

app.post("/api/prompt-engineer", async (req, res) => {
  try {
    const idea = typeof req.body?.idea === "string" ? req.body.idea.trim() : "";
    const language = req.body?.language === "en" ? "English" : "Arabic";
    if (!idea || idea.length > 4000) {
      return res.status(400).json({ error: "اكتب فكرة من 1 إلى 4000 حرف." });
    }
    if (!client) return res.status(503).json({ error: "الخادم يحتاج إعداد OPENAI_API_KEY." });

    const response = await client.responses.create({
      model: process.env.OPENAI_TEXT_MODEL || "gpt-6.3-astra",
      instructions: `You are TRANTE AI Prompt Engineer, an expert creative prompt writer.
Return a polished, detailed, ready-to-use image-generation prompt in ${language}.
Structure it with subject, composition, lighting, style, camera/render details, and negative constraints.
Do not claim an image has been generated.`,
      input: idea
    });
    res.json({ prompt: response.output_text || "" });
  } catch (error) {
    console.error("Prompt endpoint failed:", error?.message || "unknown error");
    res.status(500).json({ error: "تعذر تنفيذ الطلب حالياً. تحقق من إعداد الخادم وحاول مجدداً." });
  }
});

app.listen(port, "0.0.0.0", () => {
  console.log(`TRANTE AI backend listening on ${port}`);
});
