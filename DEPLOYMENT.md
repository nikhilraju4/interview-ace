# Deployment Guide

## Prerequisites

1. **OpenRouter API Key**
   - Visit https://openrouter.ai/
   - Sign up for a free account
   - Get your API key from the dashboard
   - Free models available: `meta-llama/llama-3.2-3b-instruct:free`

2. **Vercel Account**
   - Sign up at https://vercel.com
   - Free tier is sufficient

## Deployment Steps

### Option 1: Deploy via Vercel Dashboard (Recommended)

1. **Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

2. **Import to Vercel**
   - Go to https://vercel.com/new
   - Click "Import Git Repository"
   - Select your repository
   - Configure project:
     - Framework Preset: Next.js
     - Root Directory: ./
     - Build Command: `npm run build`
     - Output Directory: `.next`

3. **Add Environment Variables**
   - In Vercel project settings, go to "Environment Variables"
   - Add:
     - Key: `OPENROUTER_API_KEY`
     - Value: Your OpenRouter API key
     - Environments: Production, Preview, Development

4. **Deploy**
   - Click "Deploy"
   - Wait for build to complete
   - Your app will be live at `https://your-project.vercel.app`

### Option 2: Deploy via Vercel CLI

1. **Install Vercel CLI**
   ```bash
   npm install -g vercel
   ```

2. **Login to Vercel**
   ```bash
   vercel login
   ```

3. **Deploy**
   ```bash
   vercel
   ```

4. **Set Environment Variables**
   ```bash
   vercel env add OPENROUTER_API_KEY
   ```
   - Select Production
   - Paste your API key

5. **Deploy to Production**
   ```bash
   vercel --prod
   ```

## Environment Variables

Required environment variables:

- `OPENROUTER_API_KEY`: Your OpenRouter API key (required)
- `NEXT_PUBLIC_APP_URL`: Your deployment URL (optional, auto-set by Vercel)

## Post-Deployment

1. **Test the Application**
   - Visit your deployment URL
   - Try starting an interview
   - Test all three interview types
   - Verify AI responses are working

2. **Monitor Usage**
   - Check OpenRouter dashboard for API usage
   - Free tier typically includes sufficient credits for testing

3. **Custom Domain (Optional)**
   - In Vercel dashboard, go to "Domains"
   - Add your custom domain
   - Follow DNS configuration instructions

## Troubleshooting

### Build Fails
- Check Node.js version (should be 18+)
- Verify all dependencies in package.json
- Check build logs in Vercel dashboard

### API Errors
- Verify OPENROUTER_API_KEY is set correctly
- Check API key is valid on OpenRouter dashboard
- Ensure you have credits/tokens available

### Runtime Errors
- Check Vercel function logs
- Verify environment variables are set
- Test API routes individually

## Local Development

1. Install dependencies:
   ```bash
   npm install
   ```

2. Create `.env.local`:
   ```env
   OPENROUTER_API_KEY=your_key_here
   NEXT_PUBLIC_APP_URL=http://localhost:3000
   ```

3. Run development server:
   ```bash
   npm run dev
   ```

4. Open http://localhost:3000

## Support

For issues:
- Check Vercel deployment logs
- Review OpenRouter API documentation
- Check Next.js documentation for framework-specific issues
