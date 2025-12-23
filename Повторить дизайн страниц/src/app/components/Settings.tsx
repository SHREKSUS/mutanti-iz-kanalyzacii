import { ChevronLeft } from 'lucide-react';
import { Link } from 'react-router-dom';
import { useState } from 'react';

export function Settings() {
  const [darkMode, setDarkMode] = useState(false);

  return (
    <div className="min-h-screen bg-white">
      <div className="bg-[#1e5a7a] text-white p-4">
        <div className="flex items-center gap-3 mb-4">
          <Link to="/news">
            <ChevronLeft className="w-6 h-6" />
          </Link>
          <h1 className="text-xl font-bold">worldskills</h1>
        </div>
        <div className="flex gap-2 text-sm">
          <button className="text-white/70">News</button>
          <button className="text-white/70">Russia</button>
          <button className="text-white/70">History</button>
        </div>
      </div>

      <div className="p-4">
        <div className="bg-gradient-to-br from-purple-600 to-purple-800 text-white p-6 rounded-lg mb-6">
          <h2 className="text-xl font-bold mb-2">Skills Change Worlds</h2>
          <p className="text-sm opacity-90">
            We've taken everything our Members need such as the event branding, competition infrastructure, technical documentation and media tools and put them in one place, a place we call Skills Change Worlds.
          </p>
        </div>

        <h2 className="text-lg font-bold mb-4">Settings</h2>
        
        <div className="space-y-4">
          <div className="flex items-center justify-between p-4 bg-gray-50 rounded-lg">
            <span className="font-medium">Dark Mode</span>
            <button
              onClick={() => setDarkMode(!darkMode)}
              className={`w-12 h-6 rounded-full relative transition-colors ${
                darkMode ? 'bg-[#1e5a7a]' : 'bg-gray-300'
              }`}
            >
              <div
                className={`w-5 h-5 bg-white rounded-full absolute top-0.5 transition-transform ${
                  darkMode ? 'translate-x-6' : 'translate-x-0.5'
                }`}
              />
            </button>
          </div>

          <div className="p-4 bg-gray-50 rounded-lg">
            <h3 className="font-medium mb-2">Notifications</h3>
            <p className="text-sm text-gray-600">Manage your notification preferences</p>
          </div>

          <div className="p-4 bg-gray-50 rounded-lg">
            <h3 className="font-medium mb-2">Language</h3>
            <p className="text-sm text-gray-600">English</p>
          </div>

          <div className="p-4 bg-gray-50 rounded-lg">
            <h3 className="font-medium mb-2">About</h3>
            <p className="text-sm text-gray-600">WorldSkills App v1.0.0</p>
          </div>
        </div>
      </div>
    </div>
  );
}
