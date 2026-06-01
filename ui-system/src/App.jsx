// src/App.jsx
import React, {useState, useEffect} from 'react';
import './App.css'
import './index.css'
import StatusCard from './components/StatusCard';
function App() {
  // Pendeteksi Status Jaringan
  const [isOnline, setIsOnline] = useState(navigator.onLine);

  useEffect(() => {
    window.addEventListener('online', () => setIsOnline(true));
    window.addEventListener('offline', () => setIsOnline(false));
  }, []);
  // Data simulasi dari BFF NestJS Modul 2
  const sensorList = [
    { id: 'S1', name: 'Ambient Temp', val: 24.5, unit: '°C', state: 'OK' },
    { id: 'S2', name: 'Pressure', val: 1012, unit: 'hPa', state: 'DANGER' },
    { id: 'S3', name: 'Core Heat', val: 88.2, unit: '°C', state: 'WARNING' },
    { id: 'S4', name: 'Battery Level', val: 12, unit: '%', state: 'WARNING' },
  ];
  return (
    // Menggunakan bg-tech-bg untuk konsistensi warna latar dari config
    <div className="min-h-screen bg-tech-bg p-safe-area font-sans text-black">
      {/* Notifikasi Offline */}
      {!isOnline && (
        <div className="fixed top-0 left-0 right-0 bg-red-600 text-white p-2 text-center z-50 animate-bounce">
          Anda sedang offline. Menampilkan data dari cache lokal.
        </div>
      )}
      {/* Header Section */}
      <header className="max-w-5xl mx-auto mb-8">
        <div className="flex items-center gap-3">
          {/* Indikator Live Status */}
          <div className="relative flex h-3 w-3">
            <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-green-400 opacity-75"></span>
            <span className="relative inline-flex rounded-full h-3 w-3 bg-green-500"></span>
          </div>

          <div>
            <h1 className="text-xl font-black uppercase tracking-tighter">
              SensorNodes <span className="text-tech-primary">Controller</span>
            </h1>
            <p className="!text-black !opacity-100 text-[10px] font-bold tracking-widest uppercase">
              Real-time Monitoring Active
            </p>
          </div>
        </div>
      </header>
      {/* Grid Dashboard */}
      <main className="max-w-5xl mx-auto grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        {sensorList.map(sensor => (
          <StatusCard
            key={sensor.id}
            label={sensor.name}
            value={sensor.val}
            unit={sensor.unit}
            status={sensor.state}
            // isCompact diatur false agar detail "Integrity Status" terlihat di layar besar
            isCompact={false}
          />
        ))}
      </main>
      {/* Footer / Status Bar untuk Mobile */}
      <footer className="max-w-5xl mx-auto mt-12 !text-black !opacity-100 text-center"><br />
        <p className="text-xs font-bold italic !text-black !opacity-100">
          BFF Node.js Connected • System Version 2.0.4
        </p>
      </footer>
    </div>
  );
}
export default App;
