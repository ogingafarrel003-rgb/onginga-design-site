# Farrel Oginga portfolio: go live guide

Everything you need is in the `farrel-site` folder:
- `index.html` is your website (your images and background are inside it)
- `config.js` holds your three connection settings
- `supabase-setup.sql` builds the backend (database, image storage, admin security)

All the services below have free plans that are enough to start.

## Step 1. Create the backend (Supabase), about 10 minutes
1. Go to supabase.com and create a free account, then click **New project**. Choose any name, set a database password and save it somewhere safe, and pick the region closest to you.
2. When the project is ready, open **SQL Editor**, click **New query**, paste everything from `supabase-setup.sql` and click **Run**. It should say "Success".
3. Open **Authentication > Users > Add user > Create new user**. Use `ogingafarrel003@gmail.com` and a strong password. Tick "Auto confirm user".
4. Open **Authentication > Sign In / Providers** (or Settings) and turn **off** "Allow new users to sign up". This makes sure only you can ever log in as admin.
5. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.

## Step 2. Connect the site
Open `config.js` in Notepad and paste the Project URL and anon key between the quotes. Save it.
Never paste the `service_role` key anywhere in the site.

## Step 3. Put it online (Netlify), about 5 minutes
1. Go to app.netlify.com/drop (create a free account if asked).
2. Drag the whole `farrel-site` folder onto the page. In a minute you get a live link like `something.netlify.app`.
3. In **Site configuration**, change the site name to something short like `farreloginga`. Your free web address then becomes `farreloginga.netlify.app` (if the name is taken, try `farrel-oginga` or `farreloginga-design`).

(Cloudflare Pages or Vercel work the same way if you prefer them.)

## Step 4 (optional, do this later). Your own web address
You do not need this to go live. Netlify gives you a free address like `farreloginga.netlify.app` and you can start with that. Buy a domain only when you are ready.

1. Buy a domain such as `farreloginga.com` (Namecheap, Porkbun) or a `.co.ke` name from a Kenyan registrar.
2. In Netlify open **Domain management > Add a domain** and follow the DNS instructions it shows you. HTTPS (the padlock) is switched on automatically.

## Step 5. Test everything
1. Open your live site and send yourself a test request through **Hire me**.
2. Scroll to the footer, click **Admin login** and log in with your admin email and password.
3. You should now see the yellow Admin mode tag, the Inbox with your test request, and the buttons for changing images and backgrounds.
4. Change one project image, then open the site in a private window. It should show the new image.

## What visitors and you can do
- **Visitors**: browse the site, view work, send a Hire me request (with a reference image), see the payment details.
- **You (admin)**: read and delete requests, view their images, and change the project pictures and the home and footer backgrounds.

## Optional: get alerts when a request arrives
In Supabase open **Database > Webhooks**, create a webhook on the `inquiries` table for **Insert** events and point it to a free Make.com or Zapier scenario that emails you or sends a WhatsApp message. Until you set this up, check the Inbox regularly.

## Keep safe
- Save your Supabase database password and admin password in a password manager.
- Back up the `farrel-site` folder.
- Update `config.js` and re-upload the folder to Netlify if you ever change the project.
