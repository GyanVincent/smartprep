# Deployment Guide - SmartPrep

## Prerequisites
- Node.js installed (v18 or higher)
- npm installed
- GitHub account
- Vercel account
- Supabase project set up

## Step 1: Install Dependencies

```bash
npm install
```

## Step 2: Set Up Environment Variables

### Local Development (.env)
Your `.env` file should contain:
```env
SUPABASE_URL="https://sjcrxrpfwrhpopmsiqwo.supabase.co"
SUPABASE_PUBLISHABLE_KEY="your-anon-key"
SUPABASE_SERVICE_ROLE_KEY="your-service-role-key"
VITE_SUPABASE_URL="https://sjcrxrpfwrhpopmsiqwo.supabase.co"
VITE_SUPABASE_PUBLISHABLE_KEY="your-anon-key"
VITE_SUPABASE_PROJECT_ID="sjcrxrpfwrhpopmsiqwo"
GROQ_API_KEY="your-groq-api-key"
```

## Step 3: Set Up Supabase Database

1. Go to your Supabase dashboard: https://supabase.com/dashboard
2. Navigate to your project (sjcrxrpfwrhpopmsiqwo)
3. Open SQL Editor
4. Run `supabase-setup.sql` first
5. Then run `insert-subjects.sql` to add subjects

## Step 4: Build the Project

```bash
npm run build
```

This will create a `dist` folder with the production build.

## Step 5: Push to GitHub

### Initialize Git (if not already done)
```bash
git init
git add .
git commit -m "Initial commit"
```

### Create GitHub Repository
1. Go to https://github.com/new
2. Create a new repository (name it "smart-prep")
3. Don't initialize with README (you already have files)

### Push to GitHub
```bash
git remote add origin https://github.com/YOUR_USERNAME/smart-prep.git
git branch -M main
git push -u origin main
```

## Step 6: Deploy to Vercel

### Option A: Deploy via Vercel Dashboard (Recommended)

1. Go to https://vercel.com/new
2. Import your GitHub repository
3. Configure the project:
   - **Framework Preset**: Other
   - **Root Directory**: `./`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`

4. Add Environment Variables:
   - `SUPABASE_URL`: Your Supabase project URL
   - `SUPABASE_PUBLISHABLE_KEY`: Your Supabase anon key
   - `SUPABASE_SERVICE_ROLE_KEY`: Your Supabase service role key
   - `VITE_SUPABASE_URL`: Your Supabase project URL
   - `VITE_SUPABASE_PUBLISHABLE_KEY`: Your Supabase anon key
   - `VITE_SUPABASE_PROJECT_ID`: sjcrxrpfwrhpopmsiqwo
   - `GROQ_API_KEY`: Your Groq API key

5. Click "Deploy"

### Option B: Deploy via Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login to Vercel
vercel login

# Deploy
vercel
```

## Step 7: Update Capacitor Config (for Mobile Apps)

After deployment, update `capacitor.config.ts`:

```typescript
server: {
  url: "https://your-vercel-app.vercel.app",
  cleartext: true,
},
```

Then sync to Capacitor:
```bash
npx cap sync
```

## Step 8: Verify Deployment

1. Visit your Vercel URL
2. Test authentication (sign up/login)
3. Test AI features (tutor, daily challenge)
4. Test database operations (practice sessions)

## Important Files to Exclude from Git

Make sure your `.gitignore` includes:
```
.env
.env.local
node_modules
dist
.vercel
.DS_Store
*.log
```

## Troubleshooting

### Build Errors
- Clear node_modules: `rm -rf node_modules && npm install`
- Clear Vercel cache: Redeploy in Vercel dashboard

### Environment Variables Not Working
- Make sure VITE_ prefixed variables are set in Vercel
- Restart the deployment after adding variables

### Supabase Connection Issues
- Verify your Supabase URL and keys are correct
- Check Supabase RLS policies
- Ensure you've run the SQL migrations

### AI Features Not Working
- Verify GROQ_API_KEY is set correctly
- Check the AI provider configuration in ai-provider.server.ts

## Continuous Deployment

Vercel will automatically redeploy when you push to GitHub:
```bash
git add .
git commit -m "Your changes"
git push
```

## Production Checklist

Before going live:
- [ ] Run all SQL migrations in Supabase
- [ ] Set all environment variables in Vercel
- [ ] Test authentication flow
- [ ] Test AI features
- [ ] Test database operations
- [ ] Update Capacitor config for mobile apps
- [ ] Add real app icons for PWA
- [ ] Test PWA installation
- [ ] Set up custom domain (optional)

## Support

For issues:
- Check Vercel deployment logs
- Check browser console for errors
- Review Supabase logs
- Check this guide's troubleshooting section
