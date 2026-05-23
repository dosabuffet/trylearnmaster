import type { ReactNode } from "react";
import "./AppShell.css";

type AppShellProps = {
  children: ReactNode;
};

export function AppShell({ children }: AppShellProps) {
  return (
    <div className="shell">
      <header className="header">
        <span className="logo">Try Learn Master</span>
      </header>
      {children}
    </div>
  );
}
