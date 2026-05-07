// File: src/components/SecurityTerminal.jsx
import React from "react";

const SecurityTerminal = ({ logs }) => {
  if (logs.length === 0) return null;

  return (
    <div className="fixed bottom-4 right-4 w-80 bg-slate-950/90 backdrop-blur-sm rounded-xl border border-slate-800 shadow-2xl z-50 overflow-hidden font-mono text-[10px]">
      <div className="px-3 py-1.5 bg-slate-900 flex justify-between items-center border-b border-slate-800">
        <span className="text-slate-500 font-bold uppercase tracking-tighter">
          Live Security Log
        </span>
        <div className="flex gap-1">
          <div className="w-2 h-2 rounded-full bg-green-500 animate-pulse"></div>
        </div>
      </div>
      <div className="p-3 h-32 overflow-y-auto flex flex-col-reverse gap-1 custom-scrollbar">
        {logs.map((log, i) => (
          <div key={i} className="animate-in slide-in-from-bottom-1">
            <span className="text-slate-600">[{log.time}]</span>{" "}
            <span
              className={
                log.type === "warning" ? "text-yellow-400" : "text-blue-400"
              }
            >
              {log.message}
            </span>
          </div>
        ))}
      </div>
    </div>
  );
};

export default SecurityTerminal;
