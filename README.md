# SmartPrep - AI-Powered Study Platform

SmartPrep is an intelligent examination preparation platform for university students featuring adaptive practice, spaced repetition, AI tutoring, and collaborative learning.

## 🚀 Features

- **AI Tutor** - Chat with an AI tutor for personalized learning assistance
- **Practice Sessions** - Adaptive practice questions with difficulty levels
- **Daily Challenges** - Daily quiz challenges to maintain consistency
- **Spaced Repetition** - Smart review scheduling based on performance
- **Study Groups** - Collaborative learning with peers
- **Analytics** - Detailed progress tracking and insights
- **Mobile Ready** - PWA support and native mobile apps via Capacitor

## 🛠️ Tech Stack

- **Frontend**: React 19, TanStack Start, TypeScript
- **Styling**: Tailwind CSS, Radix UI, Framer Motion
- **Backend**: Supabase (PostgreSQL, Auth, Storage)
- **AI**: Groq AI (fast inference)
- **Mobile**: Capacitor (iOS & Android)
- **Build**: Vite

## 📋 Prerequisites

- Node.js 18+ and npm
- Supabase account
- Groq API key

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/smart-prep.git
cd smart-prep
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Set Up Environment Variables

Create a `.env` file in the root directory:

```env
SUPABASE_URL="your-supabase-url"
SUPABASE_PUBLISHABLE_KEY="your-supabase-anon-key"
SUPABASE_SERVICE_ROLE_KEY="your-supabase-service-role-key"
VITE_SUPABASE_URL="your-supabase-url"
VITE_SUPABASE_PUBLISHABLE_KEY="your-supabase-anon-key"
VITE_SUPABASE_PROJECT_ID="your-project-id"
GROQ_API_KEY="your-groq-api-key"
```

### 4. Set Up Supabase Database

1. Go to your Supabase dashboard
2. Open SQL Editor
3. Run `supabase-setup.sql`
4. Run `insert-subjects.sql`

### 5. Run Development Server

```bash
npm run dev
```

Open http://localhost:5173 in your browser.

## 📦 Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run lint` - Run ESLint
- `npm run format` - Format code with Prettier

## 🌐 Deployment

### Vercel

1. Push your code to GitHub
2. Import repository in Vercel
3. Configure environment variables
4. Deploy

See [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) for detailed instructions.

### Mobile Apps

```bash
npm run build
npx cap add android
npx cap add ios
npx cap sync
npx cap open android  # or ios
```

See [PWA_AND_MOBILE_SETUP.md](./PWA_AND_MOBILE_SETUP.md) for details.

## 📚 Project Structure

```
smart-prep/
├── public/              # Static assets (icons, manifest)
├── src/
│   ├── components/      # Reusable components
│   ├── integrations/    # Supabase integration
│   ├── lib/            # Utilities and helpers
│   ├── routes/         # Page routes
│   └── styles.css      # Global styles
├── supabase/
│   └── migrations/     # Database migrations
└── package.json
```

## 🔐 Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `SUPABASE_URL` | Supabase project URL | Yes |
| `SUPABASE_PUBLISHABLE_KEY` | Supabase anon key | Yes |
| `SUPABASE_SERVICE_ROLE_KEY` | Supabase service role key | Yes |
| `VITE_SUPABASE_URL` | Supabase project URL (client) | Yes |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | Supabase anon key (client) | Yes |
| `VITE_SUPABASE_PROJECT_ID` | Supabase project ID | Yes |
| `GROQ_API_KEY` | Groq AI API key | Yes |

## 📖 Database Schema

The application uses the following main tables:
- `profiles` - User profiles
- `subjects` - Course subjects
- `topics` - Subject topics
- `questions` - Practice questions
- `practice_sessions` - User practice sessions
- `tutor_conversations` - AI chat conversations
- `daily_challenges` - Daily quiz challenges
- `study_groups` - Collaborative study groups

See `supabase-setup.sql` for complete schema.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is private and proprietary.

## 🆘 Support

For issues and questions:
- Check the [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md)
- Review the [PWA_AND_MOBILE_SETUP.md](./PWA_AND_MOBILE_SETUP.md)
- Open an issue on GitHub

## 🙏 Acknowledgments

- Built with [TanStack Start](https://tanstack.com/start)
- UI components from [Radix UI](https://www.radix-ui.com/)
- Styled with [Tailwind CSS](https://tailwindcss.com/)
- Backend powered by [Supabase](https://supabase.com/)
- AI by [Groq](https://groq.com/)
