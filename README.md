# Digital Theab V2.0

Khmer-first digital wedding invitation platform starter.

## Included
- Next.js App Router + TypeScript + Tailwind
- Khmer luxury gold / cream landing page
- Starter login and registration screens (UI only)
- Supabase SQL schema for profiles, templates, invitations
- Environment variable example

## Run locally
1. Install Node.js 20+
2. Run `npm install`
3. Copy `.env.example` to `.env.local` and fill in Supabase project values
4. Run `npm run dev`

## Deploy
Push this folder to the GitHub repository, import it into Vercel, configure the environment variables, then deploy.

## Important before production
Authentication forms are currently UI placeholders. Configure Supabase Auth, secure admin role assignment, storage buckets and admin-only RLS policies before accepting real customer data. Do not expose the Supabase service-role key in browser code.
