import { House, Newspaper, Trophy, History as HistoryIcon, Settings } from 'lucide-react';
import { Link, useLocation } from 'react-router-dom';

export function BottomNav() {
  const location = useLocation();
  
  const isActive = (path: string) => location.pathname === path;

  return (
    <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200">
      <div className="flex justify-around items-center h-16">
        <Link
          to="/"
          className={`flex flex-col items-center justify-center flex-1 ${
            isActive('/') ? 'text-[#1e5a7a]' : 'text-gray-400'
          }`}
        >
          <House className="w-6 h-6" />
          <span className="text-xs mt-1">Home</span>
        </Link>

        <Link
          to="/news"
          className={`flex flex-col items-center justify-center flex-1 ${
            isActive('/news') ? 'text-[#1e5a7a]' : 'text-gray-400'
          }`}
        >
          <Newspaper className="w-6 h-6" />
          <span className="text-xs mt-1">News</span>
        </Link>

        <Link
          to="/rankings"
          className={`flex flex-col items-center justify-center flex-1 ${
            isActive('/rankings') ? 'text-[#1e5a7a]' : 'text-gray-400'
          }`}
        >
          <Trophy className="w-6 h-6" />
          <span className="text-xs mt-1">Rankings</span>
        </Link>

        <Link
          to="/history"
          className={`flex flex-col items-center justify-center flex-1 ${
            isActive('/history') ? 'text-[#1e5a7a]' : 'text-gray-400'
          }`}
        >
          <HistoryIcon className="w-6 h-6" />
          <span className="text-xs mt-1">History</span>
        </Link>

        <Link
          to="/settings"
          className={`flex flex-col items-center justify-center flex-1 ${
            isActive('/settings') ? 'text-[#1e5a7a]' : 'text-gray-400'
          }`}
        >
          <Settings className="w-6 h-6" />
          <span className="text-xs mt-1">Settings</span>
        </Link>
      </div>
    </div>
  );
}