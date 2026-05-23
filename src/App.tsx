import { Route, Routes } from "react-router-dom";
import { HomePage } from "./pages/HomePage";
import { AppShell } from "./components/AppShell";

export default function App() {
  return (
    <AppShell>
      <Routes>
        <Route path="/" element={<HomePage />} />
      </Routes>
    </AppShell>
  );
}
