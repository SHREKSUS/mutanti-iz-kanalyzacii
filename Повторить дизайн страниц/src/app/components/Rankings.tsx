import { Link } from 'react-router-dom';
import { ChevronLeft } from 'lucide-react';

export function Rankings() {
  const rankings = [
    { rank: 1, country: 'Korea', flag: '🇰🇷', score: '100' },
    { rank: 2, country: 'Chinese Taipei', flag: '🇹🇼', score: '95' },
    { rank: 3, country: 'Brazil', flag: '🇧🇷', score: '92' },
    { rank: 4, country: 'Switzerland', flag: '🇨🇭', score: '88' },
  ];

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
          <button className="text-white border-b-2 border-white pb-1">History</button>
        </div>
      </div>

      <div className="p-4">
        <div className="bg-gradient-to-br from-purple-600 to-purple-800 text-white p-6 rounded-lg mb-4">
          <h2 className="text-xl font-bold mb-2">Skills Change Worlds</h2>
          <p className="text-sm opacity-90">
            We've taken everything our Members need such as the event branding, competition infrastructure, technical documentation and media tools and put them in one place, a place we call Skills Change Worlds.
          </p>
        </div>

        <h2 className="text-lg font-bold mb-3">Medal Rankings</h2>
        <div className="space-y-2">
          {rankings.map((item) => (
            <Link
              key={item.rank}
              to={`/country/${item.country.toLowerCase()}`}
              className="flex items-center gap-3 p-3 bg-gray-50 rounded-lg"
            >
              <div className="text-2xl">{item.flag}</div>
              <div className="flex-1">
                <div className="font-semibold">{item.country}</div>
                <div className="text-xs text-gray-500">#{item.rank}</div>
              </div>
              <div className="text-sm text-gray-400">{item.score}</div>
            </Link>
          ))}
        </div>
      </div>
    </div>
  );
}
