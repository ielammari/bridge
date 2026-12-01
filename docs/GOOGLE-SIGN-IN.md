# Google sign-in

Candidates can sign in with Google: its button gives the browser an ID token, which the server checks against Google's keys before issuing its own session token, with no redirect and no client secret. Without a client ID, the button is hidden and everything else still works.

1. In the [Google Cloud console](https://console.cloud.google.com/), create a project.
2. Under **Google Auth Platform**, configure the consent screen. While it is in **Testing**, add the Google accounts allowed to sign in as test users.
3. Create an **OAuth client** of type **Web application**. Add `http://localhost:8080` and `http://localhost:5173` as **Authorized JavaScript origins**, and your real domain in production. Leave the redirect URIs empty.
4. Put the client ID in `.env`:
   ```properties
   BRIDGE_GOOGLE_CLIENT_ID=1234567890-abc.apps.googleusercontent.com
   ```
5. Restart the application and reload the page. `GET /api/v1/auth/providers` now returns the ID.

Only the client ID is needed, so the JSON file Google offers to download can be skipped. If you keep it, leave it under its default name, which `.gitignore` excludes.
