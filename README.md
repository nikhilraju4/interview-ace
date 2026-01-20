# Interview Ace - AI-Powered Interview Prep Platform

A modern, full-stack interview preparation platform powered by AI. Practice technical, behavioral, and case study interviews with real-time AI feedback.

## Features

- 🤖 **AI-Powered Mock Interviews** - Practice with intelligent AI interviewer
- 📊 **Real-time Feedback** - Get instant scoring and improvement suggestions
- 🎯 **Multiple Interview Types** - Technical, Behavioral, and Case Study interviews
- 💡 **Smart Question Bank** - Curated questions for different difficulty levels
- 📈 **Progress Tracking** - Monitor your improvement over time
- ⚡ **Fast & Responsive** - Optimized performance with loading states
- 🎨 **Modern UI/UX** - Beautiful design with smooth animations

## Tech Stack

- **Frontend**: Next.js 15, React 18, TypeScript
- **Styling**: Tailwind CSS, Framer Motion
- **AI**: OpenRouter API (Free tier available)
- **Deployment**: Vercel

## Getting Started

### Prerequisites

- Node.js 18+ installed
- OpenRouter API key (get free tokens at https://openrouter.ai/)

### Installation

1. Clone the repository
2. Install dependencies:

```bash
npm install
```

3. Create `.env.local` file:

```env
OPENROUTER_API_KEY=your_api_key_here
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

4. Run the development server:

```bash
npm run dev
```

5. Open [http://localhost:3000](http://localhost:3000)

## Deployment

### Deploy to Vercel

1. Push code to GitHub
2. Import project in Vercel
3. Add environment variable: `OPENROUTER_API_KEY`
4. Deploy!

## Features in Detail

### Interview Types

1. **Technical Interviews**
   - Data Structures & Algorithms
   - System Design
   - Coding challenges

2. **Behavioral Interviews**
   - Leadership scenarios
   - Team collaboration
   - Problem-solving situations

3. **Case Study Interviews**
   - Business analysis
   - Product strategy
   - Market evaluation

### AI Capabilities

- Contextual follow-up questions
- Detailed answer evaluation
- Personalized improvement tips
- Scoring across multiple dimensions

## License

MIT License - feel free to use for your projects!
