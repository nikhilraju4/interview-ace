# Interview Ace - Quick Setup Guide

## 🚀 Your Project is Ready!

The application is currently running at: **http://localhost:3000**

## ⚙️ Initial Setup Required

### Step 1: Get Your OpenRouter API Key

1. Visit https://openrouter.ai/
2. Sign up for a free account
3. Go to Keys section
4. Create a new API key
5. Copy your API key (starts with `sk-or-v1-`)

### Step 2: Configure Environment Variables

Create a file named `.env.local` in the project root with:

```env
OPENROUTER_API_KEY=sk-or-v1-your-actual-api-key-here
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

**Important:** Replace `sk-or-v1-your-actual-api-key-here` with your actual OpenRouter API key!

### Step 3: Restart the Development Server

After adding your API key:

```bash
# Stop the current server (Ctrl+C)
# Then restart:
npm run dev
```

## 🌐 Deploy to Vercel (Free Hosting)

### Quick Deploy Steps:

1. **Initialize Git Repository**
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Interview Ace"
   ```

2. **Push to GitHub**
   - Create a new repository on GitHub
   - Push your code:
   ```bash
   git remote add origin https://github.com/YOUR-USERNAME/interview-ace.git
   git branch -M main
   git push -u origin main
   ```

3. **Deploy on Vercel**
   - Go to https://vercel.com/new
   - Import your GitHub repository
   - Add environment variable:
     - **Key:** `OPENROUTER_API_KEY`
     - **Value:** Your OpenRouter API key
   - Click **Deploy**

4. **Your Live URL**
   - You'll get a URL like: `https://interview-ace-xxxx.vercel.app`
   - Share this URL for submission!

## 📋 Features Checklist

✅ Modern, responsive UI with beautiful design
✅ Three interview types (Technical, Behavioral, Case Study)
✅ AI-powered question generation
✅ Real-time answer evaluation
✅ Detailed feedback and scoring
✅ Smooth animations and loading states
✅ Error handling and retry mechanisms
✅ Clean API architecture
✅ Production-ready build

## 🧪 Testing the Application

1. Open http://localhost:3000
2. Select an interview type
3. Click "Start Interview"
4. Answer the questions
5. Review your feedback

## 🎯 Project Structure

```
interview-ace/
├── app/
│   ├── api/              # API routes
│   │   └── interview/    # Interview endpoints
│   ├── interview/        # Interview page
│   ├── layout.tsx        # Root layout
│   ├── page.tsx          # Home page
│   └── globals.css       # Global styles
├── lib/
│   └── openrouter.ts     # AI integration
├── components/           # Reusable components (future use)
└── public/               # Static assets
```

## 💡 Free AI Model Used

- **Model:** `meta-llama/llama-3.2-3b-instruct:free`
- **Provider:** OpenRouter
- **Cost:** Free tier (sufficient for testing)

## 🛠️ Tech Stack

- **Frontend:** Next.js 15, React 18, TypeScript
- **Styling:** Tailwind CSS
- **Icons:** Lucide React
- **Animations:** Framer Motion
- **AI:** OpenRouter API
- **Deployment:** Vercel

## 📝 Troubleshooting

### API Key Issues
- Make sure `.env.local` file exists in the root directory
- Verify your API key is valid on OpenRouter dashboard
- Restart the dev server after adding the key

### Build Errors
- Run `npm install` to ensure all dependencies are installed
- Check Node.js version (should be 18+)
- Clear `.next` folder and rebuild: `rm -rf .next && npm run build`

### Deployment Issues
- Verify environment variables are set in Vercel
- Check deployment logs in Vercel dashboard
- Ensure you have credits available on OpenRouter

## 🎓 Submission Checklist

For your assignment submission, provide:

1. ✅ **Live Deployment URL** - Your Vercel URL
2. ✅ **GitHub Repository** - Link to your code
3. ✅ **README.md** - Documentation (included)
4. ✅ **Working Demo** - Fully functional app
5. ✅ **AI Integration** - OpenRouter implemented
6. ✅ **Clean Code** - Well-structured and documented

## 📞 Support

If you encounter any issues:
- Check the DEPLOYMENT.md file for detailed deployment guide
- Review API logs in Vercel dashboard
- Verify OpenRouter API usage and limits
- Check Next.js documentation for framework-specific questions

---

**Good luck with your submission! 🚀**
