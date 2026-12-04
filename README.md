# Sadna Lite

צ'אט אחד עם **Claude** ו-**ChatGPT** ביחד, על המחשב שלך, עם החשבונות שלך.

One chat window for Claude and ChatGPT together, on your own computer, with your own accounts.

## הורדה

[⬇️ להורדת SadnaLite.zip (Windows)](https://github.com/eliyahuf/sadna-lite/releases/latest/download/SadnaLite.zip)

## מה צריך לפני (פעם אחת)

1. **Node.js** מ-[nodejs.org](https://nodejs.org).
2. **Claude Code**: מ-[claude.com/download](https://claude.com/download), או בטרמינל:
   ```
   npm install -g @anthropic-ai/claude-code
   ```
   ואז להריץ `claude` פעם אחת ולהתחבר עם החשבון שלך.
3. **ChatGPT (Codex)**: בטרמינל:
   ```
   npm install -g @openai/codex
   ```
   ואז `codex login` ולהתחבר עם חשבון ה-ChatGPT שלך.

## הפעלה

1. לחלץ את ה-zip ולפתוח את `SadnaLite.exe`.
2. נפתח חלון שחור (להשאיר אותו פתוח), והאפליקציה נפתחת בדפדפן.
3. אם Windows מזהיר ("Windows protected your PC"), זה כי התוכנה לא חתומה: **More info** ← **Run anyway**.

## שימוש

- **Chat**: שולחים ל-Claude, ל-ChatGPT, או Auto שבוחר לבד.
- **Both**: שניהם עונים על אותה שאלה, זה ליד זה.

## פרטיות

הכל נשאר אצלך: הצ'אטים וההגדרות נשמרים במחשב שלך (`%APPDATA%\Sadna Lite`), והקבצים בתיקייה `SadnaLite` שבתיקיית המשתמש. כל התקנה מתחילה נקייה. Sadna Lite לא רואה ולא שומרת סיסמאות: Claude ו-ChatGPT מתחברים דרך האפליקציות הרשמיות שלהם.
