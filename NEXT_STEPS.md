# Next Steps - Push to GitHub & Deploy to Vercel

## ✅ What's Already Done

- ✅ Dependencies installed (npm install)
- ✅ Project built successfully (npm run build)
- ✅ Git initialized
- ✅ First commit created
- ✅ .gitignore configured (excludes .env, node_modules, dist)
- ✅ Vercel configuration created
- ✅ README.md created
- ✅ Deployment guide created
- ✅ PWA and mobile setup configured

## 📝 Next Steps for You

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `smart-prep`
3. Description: `AI-powered study platform for university students`
4. **IMPORTANT**: Do NOT initialize with README, .gitignore, or license (you already have these)
5. Click "Create repository"

### Step 2: Push to GitHub

Replace `YOUR_USERNAME` with your actual GitHub username:

```bash
git remote add origin https://github.com/YOUR_USERNAME/smart-prep.git
git branch -M main
git push -u origin main
```

### Step 3: Deploy to Vercel

#### Option A: Via Vercel Dashboard (Easiest)

1. Go to https://vercel.com/new
2. Click "Import" next to your GitHub repository
3. Configure:
   - **Framework Preset**: Other
   - **Root Directory**: `./` (leave as is)
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`

4. **Add Environment Variables** (Critical!):
   - `SUPABASE_URL`: `https://sjcrxrpfwrhpopmsiqwo.supabase.co`
   - `SUPABASE_PUBLISHABLE_KEY`: Your anon key from .env
   - `SUPABASE_SERVICE_ROLE_KEY`: Your service role key from .env
   - `VITE_SUPABASE_URL`: `https://sjcrxrpfwrhpopmsiqwo.supabase.co`
   - `VITE_SUPABASE_PUBLISHABLE_KEY`: Your anon key from .env
   - `VITE_SUPABASE_PROJECT_ID`: `sjcrxrpfwrhpopmsiqwo`
   - `GROQ_API_KEY`: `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`

5. Click "Deploy"

#### Option B: Via Vercel CLI

```bash
npm i -g vercel
vercel login
vercel
```

### Step 4: Set Up Supabase Database (Before Testing)

1. Go to https://supabase.com/dashboard
2. Select your project (sjcrxrpfwrhpopmsiqwo)
3. Open SQL Editor
4. Run `supabase-setup.sql` first
5. Run `insert-subjects.sql` to add subjects

### Step 5: Test Your Deployment

1. Visit your Vercel URL
2. Test sign up/login
3. Test AI tutor
4. Test daily challenge
5. Test practice sessions

## 🔑 Important Notes

### Environment Variables
- **Never commit .env file** (it's in .gitignore)
- **Must add all environment variables in Vercel** or the app won't work
- Copy values from your local `.env` file

### Supabase Database
- **Must run SQL migrations** before the app will work properly
- Run both `supabase-setup.sql` and `insert-subjects.sql`

### Continuous Deployment
- After initial setup, Vercel will auto-deploy when you push to GitHub
- Just run: `git add . && git commit -m "message" && git push`

## 📱 Mobile App Setup (Optional)

After deploying to Vercel:

1. Update `capacitor.config.ts`:
   ```typescript
   server: {
     url: "https://your-vercel-app.vercel.app",
   }
   ```

2. Build and sync:
   ```bash
   npm run build
   npx cap add android
   npx cap add ios
   npx cap sync
   npx cap open android
   ```

## 🆘 Troubleshooting

### Build Fails
```bash
rm -rf node_modules
npm install
npm run build
```

### Environment Variables Not Working
- Check Vercel dashboard → Settings → Environment Variables
- Make sure all 7 variables are set
- Redeploy after adding variables

### Supabase Connection Error
- Verify URL and keys are correct
- Check Supabase dashboard → Settings → API
- Ensure SQL migrations were run

### Git Push Fails
```bash
git remote -v  # Check remote
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/smart-prep.git
git push -u origin main
```

## 📚 Additional Resources

- Full deployment guide: `DEPLOYMENT_GUIDE.md`
- PWA/Mobile setup: `PWA_AND_MOBILE_SETUP.md`
- Project README: `README.md`

## ✨ You're Ready!

Once you complete Steps 1-3, your app will be live on Vercel and accessible worldwide!
