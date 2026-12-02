import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'RIDER | Your Ride, Your Way',
  description: 'Book a bike, auto or cab with RIDER.',
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
