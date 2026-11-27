import type { ReactNode } from "react";

export const metadata = {
  title: "Horse Game Accounts API",
  description: "Central accounts and GameSave sync for Horse Game",
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body style={{ fontFamily: "Georgia, serif", margin: "2rem", background: "#f3efe6", color: "#1f2a1a" }}>
        {children}
      </body>
    </html>
  );
}
