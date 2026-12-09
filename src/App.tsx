import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Route, Routes, Navigate } from "react-router-dom";
import { Toaster as Sonner } from "@/components/ui/sonner";
import { TooltipProvider } from "@/components/ui/tooltip";
import { BottomNav } from "@/components/BottomNav";
import Dashboard from "./pages/Dashboard";
import Transactions from "./pages/Transactions";
import AddExpense from "./pages/AddExpense";
import Groups from "./pages/Groups";
import Insights from "./pages/Insights";
import SmsEngine from "./pages/SmsEngine";
import Settings from "./pages/Settings";
import NotFound from "./pages/NotFound";

const queryClient = new QueryClient();

const AppRoutes = () => (
  <Routes>
    <Route path="/auth" element={<Navigate to="/" replace />} />
    <Route path="/" element={<Dashboard />} />
    <Route path="/transactions" element={<Transactions />} />
    <Route path="/add" element={<AddExpense />} />
    <Route path="/groups" element={<Groups />} />
    <Route path="/sms-engine" element={<SmsEngine />} />
    <Route path="/insights" element={<Insights />} />
    <Route path="/settings" element={<Settings />} />
    <Route path="*" element={<NotFound />} />
  </Routes>
);

const App = () => (
  <QueryClientProvider client={queryClient}>
    <TooltipProvider>
      <Sonner position="top-center" toastOptions={{ className: 'bg-card border-border text-foreground' }} />
      <BrowserRouter>
        <div className="app-shell">
          <AppRoutes />
          <BottomNav />
        </div>
      </BrowserRouter>
    </TooltipProvider>
  </QueryClientProvider>
);

export default App;
