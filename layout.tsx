import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'Digital Theab | ធៀបការឌីជីថល', description: 'បង្កើតធៀបការឌីជីថលដ៏ស្រស់ស្អាត និងងាយស្រួលចែករំលែក' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="km"><body>{children}</body></html>; }
