export function Home() {
  return (
    <div className="min-h-screen bg-gradient-to-br from-[#1e5a7a] to-[#2d7a9f] flex flex-col items-center justify-center px-6 text-white">
      <div className="mb-12">
        <svg viewBox="0 0 150 120" className="w-32 h-32 fill-white">
          <path d="M75 10 L95 50 L85 50 L95 70 L75 110 L55 70 L65 70 L55 50 L45 50 Z" />
          <path d="M35 50 L45 80 L25 80 Z" opacity="0.7" />
          <path d="M115 50 L105 80 L125 80 Z" opacity="0.7" />
        </svg>
      </div>
      <h1 className="text-4xl font-bold mb-2">worldskills</h1>
    </div>
  );
}
