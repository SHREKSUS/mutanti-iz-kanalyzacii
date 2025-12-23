import { ChevronLeft } from 'lucide-react';
import { Link, useParams } from 'react-router-dom';

export function CountryResults() {
  const { name } = useParams<{ name: string }>();

  const medals = [
    { name: 'Theodore Marklin', skill: 'Plastering and Drywall', medal: 'gold', color: 'bg-yellow-500' },
    { name: 'Kirstine Wilson', skill: 'Web Technologies', medal: 'silver', color: 'bg-gray-400' },
    { name: 'Skylar Harris', skill: 'Graphic Design', medal: 'bronze', color: 'bg-orange-600' },
    { name: 'Katrina Johnson', skill: 'IT Software Solutions', medal: 'bronze', color: 'bg-orange-600' },
    { name: 'Tigole Moonfo', skill: 'Cloud Computing', medal: 'silver', color: 'bg-gray-400' },
    { name: 'Ken Miller', skill: 'Mobile Robotics', medal: 'bronze', color: 'bg-orange-600' },
  ];

  return (
    <div className="min-h-screen bg-white">
      <div className="bg-[#1e5a7a] text-white p-4">
        <div className="flex items-center gap-3 mb-4">
          <Link to="/history">
            <ChevronLeft className="w-6 h-6" />
          </Link>
          <h1 className="text-xl font-bold">Results</h1>
        </div>
      </div>

      <div className="p-4">
        <div className="flex items-center gap-4 mb-6 p-4 bg-gray-50 rounded-lg">
          <div className="text-5xl">🇰🇷</div>
          <div>
            <h2 className="text-2xl font-bold">{name || 'Korea'}</h2>
            <div className="flex gap-4 mt-2 text-sm">
              <div>
                <div className="text-yellow-500 font-semibold">🥇 Gold Medal</div>
              </div>
            </div>
          </div>
        </div>

        <h3 className="text-lg font-bold mb-3">Medalists</h3>
        <div className="grid grid-cols-2 gap-3">
          {medals.map((medalist, index) => (
            <div key={index} className="p-4 bg-gray-50 rounded-lg">
              <div className="w-16 h-16 bg-gray-300 rounded-full mb-3 mx-auto" />
              <h4 className="font-semibold text-sm text-center mb-1">{medalist.name}</h4>
              <p className="text-xs text-gray-500 text-center mb-2">{medalist.skill}</p>
              <div className={`${medalist.color} text-white text-xs px-2 py-1 rounded text-center`}>
                {medalist.medal.charAt(0).toUpperCase() + medalist.medal.slice(1)} Medal
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
