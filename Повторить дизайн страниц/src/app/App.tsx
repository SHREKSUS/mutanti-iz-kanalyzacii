import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { Home } from './components/Home';
import { News } from './components/News';
import { Rankings } from './components/Rankings';
import { History } from './components/History';
import { CountryResults } from './components/CountryResults';
import { Settings } from './components/Settings';
import { BottomNav } from './components/BottomNav';

export default function App() {
  return (
    <BrowserRouter>
      <div className="min-h-screen bg-white pb-16">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/news" element={<News />} />
          <Route path="/rankings" element={<Rankings />} />
          <Route path="/history" element={<History />} />
          <Route path="/country/:name" element={<CountryResults />} />
          <Route path="/settings" element={<Settings />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
        <BottomNav />
      </div>
    </BrowserRouter>
  );
}
