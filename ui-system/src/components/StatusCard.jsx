import React from 'react';
const StatusCard = ({ label, value, unit, status, isCompact }) => {
    const statusStyles = {
        OK: 'border-tech-primary bg-blue-50 text-blue-900',    
        WARNING: 'border-tech-warning bg-amber-50 text-amber-900',
        DANGER: 'border-tech-danger bg-red-50 text-red-900',     
        default: 'border-gray-200 bg-tech-bg text-gray-800'
    };
    const currentStyle = statusStyles[status] || statusStyles.default;
    return (
        <div className={`p-safe-area rounded-xl border-l-8 shadow-sm transition-all ${currentStyle}`}>
            <p className="text-[10px] font-bold uppercase tracking-widest">{label}</p>

            <div className="flex items-baseline gap-1 mt-1">
                <h2 className="text-3xl font-black">{value}</h2>
                <span className="text-sm font-medium">{unit}</span>
            </div>
            {
                !isCompact && (
                    <div className="mt-4 pt-3 border-t border-black/5 flex justify-between items-center text-[10px]">
                        <span className="font-medium">INTEGRITY STATUS: </span>
                        <span className="font-black px-2 py-0.5 rounded bg-white/50 borderborder-black/5">
                            {status === 'OK' ? 'SYSTEM SECURE' : 'ACTION REQUIRED'}
                        </span>
                    </div>
                )
            }
        </div >
    );
};
export default StatusCard;