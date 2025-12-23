import { ChevronLeft, ChevronRight } from 'lucide-react';
import { Link } from 'react-router-dom';

export function History() {
  const countries = [
    { name: 'Thailand', flag: '🇹🇭', score: '85' },
    { name: 'Hungary', flag: '🇭🇺', score: '82' },
    { name: 'Sweden', flag: '🇸🇪', score: '80' },
    { name: 'Hong Kong, China', flag: '🇭🇰', score: '78' },
    { name: 'Brazil', flag: '🇧🇷', score: '75' },
    { name: 'Netherlands', flag: '🇳🇱', score: '72' },
  ];

  const timeline = [
    { date: '16-19 September 2024', event: 'WorldSkills Lyon 2024', description: 'The WorldSkills Global Conference will take place following the proclamation...' },
    { date: '12-17 August 2019', event: 'WorldSkills Kazan 2019', description: 'Around 1300 competitors from more than 60 countries...' },
    { date: '14-19 October 2017', event: 'WorldSkills Abu Dhabi 2017', description: 'More than 1,300 young people from 59 Member Nations...' },
  ];

  return (
    <div className="min-h-screen bg-white">
      <div className="bg-[#1e5a7a] text-white p-4">
        <div className="flex items-center justify-between mb-4">
          <Link to="/rankings">
            <ChevronLeft className="w-6 h-6" />
          </Link>
          <h1 className="text-xl font-bold">worldskills</h1>
          <div className="w-6 h-6" />
        </div>
        <div className="flex gap-2 text-sm">
          <button className="text-white/70">News</button>
          <button className="text-white/70">Russia</button>
          <button className="text-white border-b-2 border-white pb-1">History</button>
        </div>
      </div>

      <div className="p-4">
        <div className="grid grid-cols-2 gap-3 mb-6">
          {countries.map((country, index) => (
            <Link
              key={index}
              to={`/country/${country.name.toLowerCase()}`}
              className="flex flex-col items-center justify-center p-4 bg-gray-50 rounded-lg"
            >
              <div className="text-4xl mb-2">{country.flag}</div>
              <div className="text-sm font-semibold text-center">{country.name}</div>
              <div className="text-xs text-gray-500 mt-1">Score: {country.score}</div>
            </Link>
          ))}
        </div>

        <h2 className="text-lg font-bold mb-3">Competition History</h2>
        <div className="space-y-3">
          {timeline.map((item, index) => (
            <div key={index} className="flex gap-3">
              <div className="flex flex-col items-center">
                <div className="w-3 h-3 bg-[#1e5a7a] rounded-full" />
                {index < timeline.length - 1 && (
                  <div className="w-0.5 h-full bg-gray-300 mt-1" />
                )}
              </div>
              <div className="flex-1 pb-4">
                <div className="text-xs text-gray-500 mb-1">{item.date}</div>
                <h3 className="font-semibold mb-1">{item.event}</h3>
                <p className="text-sm text-gray-600">{item.description}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
