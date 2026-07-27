"use client";

import React, { useState, useEffect, Suspense } from 'react';
import Link from 'next/link';
import Image from 'next/image';
import { Search, Ghost, MapPin } from 'lucide-react';
import { useSearchParams } from 'next/navigation';
import { useBranch } from '@/app/context/BranchContext';
import BranchSelector from '@/components/BranchSelector';
import { ThemeToggle } from '@/app/components/ThemeToggle';
import { MenuSkeleton } from './MenuSkeleton';
import staticMenu from '@/data/menu.json';

type Product = {
  id: string;
  name: string;
  price: number;
  category: string;
  isAvailable: boolean;
  image: string;
  hasCustomization?: boolean;
  customizationOptions?: {
    temps: string[];
    sizes: string[];
  };
};

function MenuContent() {
  const { selectedBranch, setBranch, locationStatus, detectNearestBranch, setShowSelector } = useBranch();
  const searchParams = useSearchParams();

  const [products, setProducts] = useState<Product[]>([]);
  const [search, setSearch] = useState('');
  const [activeCategory, setActiveCategory] = useState('ALL');
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [showConsent, setShowConsent] = useState(false);

  const orderId = searchParams.get('order_id');

  useEffect(() => {
    if (!orderId && !selectedBranch && locationStatus === 'idle' && !isLoading) {
      setShowConsent(true);
    } else {
      setShowConsent(false);
    }
  }, [selectedBranch, locationStatus, orderId, isLoading]);

  const handleAllowLocation = () => {
    setShowConsent(false);
    detectNearestBranch();
  };

  const handleManualSelection = () => {
    setShowConsent(false);
    setShowSelector(true);
  };

  useEffect(() => {
    if (!selectedBranch) {
      setProducts([]);
      setIsLoading(false);
      return;
    }
    setProducts(staticMenu as Product[]);
    setIsLoading(false);
  }, [selectedBranch]);

  const categories = ['ALL', ...Array.from(new Set(products.map(p => p.category)))];
  const filteredProducts = products.filter((p) => {
    const matchCat = activeCategory === 'ALL' || p.category === activeCategory;
    const matchSearch = p.name.toLowerCase().includes(search.toLowerCase());
    return matchCat && matchSearch;
  });

  if (orderId || (isLoading && !orderId && selectedBranch)) return <MenuSkeleton />;

  return (
    <div className="min-h-screen bg-white dark:bg-[#080808] text-neutral-900 dark:text-[#e0e0e0] font-sans selection:bg-[#FBC02D] selection:text-black transition-colors duration-500">
      <style jsx global>{`* { -webkit-tap-highlight-color: transparent; }`}</style>

      <nav className="fixed top-0 left-0 right-0 z-40 h-20 px-4 md:px-8 flex items-center justify-between bg-[#080808]/80 backdrop-blur-md border-b border-white/5 transition-colors duration-500">
        <Link href="/" className="flex items-center gap-2 group active:scale-95 transition-transform duration-200">
          <div className="px-3 py-1 bg-white/5 border border-white/10 rounded-lg group-hover:border-[#FBC02D]/50 group-hover:bg-white/10 transition-all duration-500 transform group-hover:-translate-y-0.5">
            <h1 className="text-base font-black tracking-tighter text-white"><span className="text-[#FBC02D]">.</span>NOL</h1>
          </div>
          <span className="hidden md:inline font-light text-lg tracking-wider uppercase text-neutral-400 group-hover:text-white transition-colors duration-500">Reserve</span>
        </Link>

        <BranchSelector
          currentBranchId={selectedBranch?.id || null}
          onSelect={setBranch}
          className="mx-auto md:mx-0"
        />

        <div className="ml-2">
          <ThemeToggle />
        </div>
      </nav>

      <section className="pt-32 pb-16 px-4 text-center border-b border-neutral-200 dark:border-white/5 bg-[radial-gradient(ellipse_at_top,_var(--tw-gradient-stops))] from-white via-neutral-50 to-neutral-100 dark:from-[#1a1a1a] dark:via-[#080808] dark:to-[#080808] transition-colors duration-500">
        <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full border border-[#FBC02D]/30 bg-[#FBC02D]/5 text-[#FBC02D] text-[10px] font-mono tracking-widest uppercase mb-4">
          Premium Selection
        </div>
        <h1 className="text-4xl md:text-7xl font-black uppercase tracking-tighter mb-4 leading-none text-neutral-900 dark:text-white">TASTE THE <span className="text-transparent bg-clip-text bg-gradient-to-r from-[#FBC02D] to-yellow-600">FUTURE</span></h1>
        <p className="text-xs md:text-sm font-mono uppercase tracking-widest text-neutral-500 dark:text-neutral-500">Display Only &middot; Online Ordering Disabled</p>
      </section>

      <div className="bg-[#FBC02D] text-black overflow-hidden py-2 relative">
        <div className="flex gap-8 animate-marquee whitespace-nowrap font-black text-xs uppercase tracking-widest w-max">
          {[...Array(4)].map((_, i) => <span key={i}>Fresh Brew Daily • Premium Beans • Signature Blends • </span>)}
        </div>
      </div>

      <div className="flex flex-col lg:flex-row relative">
        <div className="flex-1 min-h-screen">
          <div className="sticky top-20 z-30 bg-[#080808]/95 backdrop-blur-xl border-b border-white/5 py-4 px-4 md:px-8 flex flex-col md:flex-row md:items-center justify-between gap-4 transition-colors duration-500">
            <div className="relative max-w-xs w-full">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-neutral-500" size={16} />
              <input type="text" placeholder="SEARCH..." className="w-full bg-white/5 border border-white/10 rounded-lg py-2 pl-10 text-xs focus:border-[#FBC02D] transition-all text-white placeholder-neutral-600 uppercase" value={search} onChange={(e) => setSearch(e.target.value)} />
            </div>
            <div className="flex gap-2 overflow-x-auto pb-2 scrollbar-hide">
              {categories.map((cat) => (
                <button key={cat} onClick={() => setActiveCategory(cat)} className={`whitespace-nowrap px-4 py-1.5 rounded-full text-[10px] font-bold uppercase tracking-widest border transition-all duration-300 ${activeCategory === cat ? 'bg-white text-black border-white' : 'bg-transparent text-neutral-500 border-white/10'}`}>{cat}</button>
              ))}
            </div>
          </div>

          <div className="p-4 md:p-8 pb-32 grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-4 md:gap-6">

            {locationStatus === 'requesting' && !selectedBranch && (
              <div className="col-span-full mb-4 bg-[#FBC02D]/10 border border-[#FBC02D]/20 rounded-xl p-4 flex flex-col items-center justify-center text-center">
                <MapPin className="w-8 h-8 text-[#FBC02D] animate-bounce mb-2" />
                <h3 className="text-[#FBC02D] font-bold text-sm uppercase tracking-widest mb-1">Mendeteksi Lokasi Terdekat...</h3>
                <p className="text-xs text-neutral-500 font-mono">Mohon izinkan akses lokasi pada browser Anda</p>
              </div>
            )}

            {!selectedBranch && locationStatus !== 'requesting' ? (
              <div className="col-span-full h-64 flex flex-col items-center justify-center text-neutral-500">
                <MapPin className="w-12 h-12 mb-4 opacity-50" />
                <p className="font-mono uppercase tracking-widest text-center">Select a location to view menu</p>
              </div>
            ) : filteredProducts.length === 0 && !isLoading ? (
              <div className="col-span-full h-64 flex flex-col items-center justify-center text-neutral-500">
                <Ghost size={48} className="mb-4 opacity-50" />
                <p className="font-mono uppercase tracking-widest text-center">No products found</p>
              </div>
            ) : filteredProducts.map((product) => (
              <div key={product.id} className="group relative bg-white dark:bg-[#111] border border-neutral-200 dark:border-white/5 rounded-xl overflow-hidden transition-all duration-300 shadow-sm hover:shadow-md dark:shadow-none">
                <div className="relative aspect-square overflow-hidden bg-neutral-100 dark:bg-[#1a1a1a]">
                  <Image src={product.image || '/placeholder.svg'} alt={product.name} fill sizes="20vw" className="object-cover group-hover:scale-110 transition-transform duration-500 opacity-100 dark:opacity-80 dark:group-hover:opacity-100" />
                  {!product.isAvailable && (
                    <div className="absolute inset-0 bg-black/60 flex items-center justify-center">
                      <span className="text-[10px] font-black uppercase tracking-widest text-white">Unavailable</span>
                    </div>
                  )}
                </div>
                <div className="p-3">
                  <h3 className="font-bold text-xs text-neutral-800 dark:text-neutral-200 line-clamp-2 mb-2 group-hover:text-[#FBC02D] transition-colors uppercase">{product.name}</h3>
                  <p className="font-mono font-bold text-xs text-[#FBC02D]">{(product.price / 1000)}<span className="text-neutral-900 dark:text-white">K</span></p>
                  {product.hasCustomization && (
                    <div className="mt-2 flex flex-wrap gap-1">
                      {(product.customizationOptions?.temps || []).map((t) => (
                        <span key={t} className="text-[8px] font-black bg-neutral-200 dark:bg-white/10 px-1.5 py-0.5 rounded text-neutral-500 dark:text-neutral-400">{t}</span>
                      ))}
                      {(product.customizationOptions?.sizes || []).map((s) => (
                        <span key={s} className="text-[8px] font-black bg-neutral-200 dark:bg-white/10 px-1.5 py-0.5 rounded text-neutral-500 dark:text-neutral-400">{s}</span>
                      ))}
                    </div>
                  )}
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>

      {showConsent && (
        <div className="fixed inset-0 z-[110] flex items-center justify-center p-4">
          <div className="absolute inset-0 bg-black/60 backdrop-blur-md" />
          <div className="relative w-full max-w-sm bg-white dark:bg-[#111] border border-neutral-200 dark:border-white/10 rounded-3xl overflow-hidden shadow-2xl animate-slide-up transition-colors duration-300">
            <div className="p-8 text-center flex flex-col items-center">
              <div className="w-20 h-20 rounded-full bg-gradient-to-tr from-[#FBC02D]/10 to-transparent flex items-center justify-center mb-6 relative">
                <div className="absolute inset-0 rounded-full border border-[#FBC02D]/20 animate-ping opacity-50"></div>
                <MapPin className="text-[#FBC02D] w-10 h-10" />
              </div>
              <h2 className="text-xl font-black uppercase tracking-tight text-neutral-900 dark:text-white mb-3 leading-tight">
                Temukan Cabang<br />Terdekat
              </h2>
              <p className="text-sm text-neutral-500 font-mono mb-8 leading-relaxed">
                Izinkan Titik Nol mengakses lokasi perangkat Anda agar kami dapat menampilkan menu dari cabang yang paling dekat dengan Anda.
              </p>
              <div className="w-full space-y-3">
                <button
                  onClick={handleAllowLocation}
                  className="w-full bg-[#FBC02D] text-black py-4 rounded-xl font-black uppercase tracking-widest hover:bg-yellow-500 transition-all active:scale-95 shadow-[0_8px_16px_-4px_rgba(251,192,45,0.4)]"
                >
                  Izinkan Akses Lokasi
                </button>
                <button
                  onClick={handleManualSelection}
                  className="w-full bg-transparent text-neutral-500 py-3 rounded-xl font-bold uppercase tracking-widest text-xs hover:text-neutral-900 dark:hover:text-white transition-colors border border-transparent hover:border-neutral-200 dark:hover:border-white/10"
                >
                  Pilih Cabang Manual
                </button>
              </div>
            </div>
          </div>
        </div>
      )}

      {error && (
        <div className="fixed bottom-6 left-6 right-6 z-[100] bg-red-900/80 border border-red-500 text-red-100 text-xs font-mono p-3 rounded-lg text-center">
          {error}
        </div>
      )}

      <style jsx>{`
        @keyframes marquee { 0% { transform: translateX(0); } 100% { transform: translateX(-50%); } }
        .animate-marquee { animation: marquee 30s linear infinite; }
        @keyframes slideUp { from { transform: translateY(100%); } to { transform: translateY(0); } }
        .animate-slide-up { animation: slideUp 0.4s cubic-bezier(0.16, 1, 0.3, 1); }
      `}</style>
    </div>
  );
}

export default function MenuPage() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#080808] flex items-center justify-center"><div className="w-6 h-6 border-2 border-[#FBC02D] rounded-full animate-ping"></div></div>}>
      <MenuContent />
    </Suspense>
  );
}