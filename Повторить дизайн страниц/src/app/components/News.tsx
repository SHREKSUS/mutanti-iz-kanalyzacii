import { Link } from 'react-router-dom';
import { Menu, Settings } from 'lucide-react';

export function News() {
  const newsItems = [
    {
      tag: 'africa 2022',
      title: '#ChangeMaker Africa 2022 launches',
      image: 'https://images.unsplash.com/photo-1560264418-c4445382edbc?w=400&h=200&fit=crop',
      date: 'Yesterday',
    },
    {
      tag: 'skills for all',
      title: '#SkillsKazakhstan: Building the infrastructure for...',
      image: 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=400&h=200&fit=crop',
      date: '2 days ago',
    },
    {
      tag: 'skills for all',
      title: '#SkillsKazakhstan: Fighting deforestation one...',
      image: 'https://images.unsplash.com/photo-1556761175-4b46a572b786?w=400&h=200&fit=crop',
      date: '3 days ago',
    },
    {
      tag: 'youth',
      title: '#SkillsKazakhstan: "We must encourage the y...',
      image: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=400&h=200&fit=crop',
      date: '5 days ago',
    },
    {
      tag: 'youth',
      title: '#SkillsKazakhstan: "We must empower young...',
      image: 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=400&h=200&fit=crop',
      date: '1 week ago',
    },
  ];

  return (
    <div className="min-h-screen bg-white">
      <div className="bg-[#1e5a7a] text-white p-4">
        <div className="flex items-center justify-between mb-4">
          <Menu className="w-6 h-6" />
          <h1 className="text-xl font-bold">worldskills</h1>
          <Link to="/settings">
            <Settings className="w-6 h-6" />
          </Link>
        </div>
        <div className="flex gap-2 text-sm">
          <button className="text-white border-b-2 border-white pb-1">News</button>
          <button className="text-white/70">Russia</button>
          <button className="text-white/70">History</button>
        </div>
      </div>

      <div className="divide-y">
        {newsItems.map((item, index) => (
          <div key={index} className="p-4 flex gap-3">
            <img
              src={item.image}
              alt={item.title}
              className="w-24 h-20 object-cover rounded"
            />
            <div className="flex-1">
              <div className="inline-block bg-purple-700 text-white text-xs px-2 py-1 rounded mb-1 uppercase">
                {item.tag}
              </div>
              <h3 className="text-sm font-semibold mb-1 line-clamp-2">{item.title}</h3>
              <p className="text-xs text-gray-500">{item.date}</p>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
