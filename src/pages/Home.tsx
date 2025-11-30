import { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { supabase } from '../lib/supabase';
import { Database } from '../lib/supabase';
import { MapPin, Phone, Clock, ChefHat } from 'lucide-react';

type MenuItem = Database['public']['Tables']['menu_items']['Row'];

export function Home() {
  const navigate = useNavigate();
  const [featuredItems, setFeaturedItems] = useState<MenuItem[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchFeaturedItems = async () => {
      const { data, error } = await supabase
        .from('menu_items')
        .select('*')
        .eq('available', true)
        .limit(6);

      if (!error && data) {
        setFeaturedItems(data);
      }
      setLoading(false);
    };

    fetchFeaturedItems();
  }, []);

  return (
    <div className="min-h-screen bg-white">
      <section className="relative h-screen bg-gradient-to-r from-slate-900 to-slate-800 flex items-center justify-center overflow-hidden">
        <div className="absolute inset-0 opacity-20">
          <div className="absolute inset-0 bg-[url('https://images.pexels.com/photos/1410235/pexels-photo-1410235.jpeg?auto=compress&cs=tinysrgb&w=600')] bg-cover bg-center" />
        </div>

        <div className="relative z-10 text-center px-4 max-w-3xl mx-auto">
          <h1 className="text-6xl md:text-7xl font-bold text-white mb-6">EasyBite</h1>
          <p className="text-xl md:text-2xl text-amber-100 mb-8">
            Delicious food, made easy. Order online, dine in, or get it delivered.
          </p>
          <div className="flex flex-col sm:flex-row gap-4 justify-center">
            <button
              onClick={() => navigate('/menu')}
              className="px-8 py-3 bg-amber-600 hover:bg-amber-700 text-white font-semibold rounded-lg transition duration-200"
            >
              Order Now
            </button>
            <button
              onClick={() => navigate('/reservations')}
              className="px-8 py-3 bg-white hover:bg-slate-100 text-slate-900 font-semibold rounded-lg transition duration-200"
            >
              Book a Table
            </button>
          </div>
        </div>
      </section>

      <section className="py-16 bg-slate-50">
        <div className="max-w-6xl mx-auto px-4">
          <div className="grid md:grid-cols-3 gap-8 mb-16">
            <div className="text-center">
              <div className="bg-amber-100 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4">
                <Clock className="w-8 h-8 text-amber-600" />
              </div>
              <h3 className="text-xl font-semibold text-slate-900 mb-2">Quick Service</h3>
              <p className="text-slate-600">Fast and efficient service without compromising quality</p>
            </div>
            <div className="text-center">
              <div className="bg-amber-100 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4">
                <ChefHat className="w-8 h-8 text-amber-600" />
              </div>
              <h3 className="text-xl font-semibold text-slate-900 mb-2">Quality Food</h3>
              <p className="text-slate-600">Fresh ingredients and authentic recipes prepared daily</p>
            </div>
            <div className="text-center">
              <div className="bg-amber-100 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-4">
                <MapPin className="w-8 h-8 text-amber-600" />
              </div>
              <h3 className="text-xl font-semibold text-slate-900 mb-2">Easy Access</h3>
              <p className="text-slate-600">Multiple ordering options: dine-in, takeout, or delivery</p>
            </div>
          </div>
        </div>
      </section>

      <section className="py-16 max-w-6xl mx-auto px-4">
        <h2 className="text-4xl font-bold text-slate-900 mb-12 text-center">Featured Dishes</h2>
        {loading ? (
          <div className="text-center py-8">
            <div className="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-amber-600" />
          </div>
        ) : (
          <div className="grid md:grid-cols-3 gap-8">
            {featuredItems.map((item) => (
              <div key={item.id} className="bg-white rounded-lg overflow-hidden shadow-lg hover:shadow-xl transition duration-300">
                {item.image_url && (
                  <img
                    src={item.image_url}
                    alt={item.name}
                    className="w-full h-48 object-cover"
                  />
                )}
                <div className="p-4">
                  <h3 className="text-lg font-semibold text-slate-900 mb-2">{item.name}</h3>
                  <p className="text-slate-600 text-sm mb-4 line-clamp-2">{item.description}</p>
                  <div className="flex justify-between items-center">
                    <span className="text-2xl font-bold text-amber-600">${item.price}</span>
                    <button
                      onClick={() => navigate('/menu')}
                      className="px-4 py-2 bg-amber-600 hover:bg-amber-700 text-white rounded-lg text-sm font-semibold transition"
                    >
                      Order
                    </button>
                  </div>
                </div>
              </div>
            ))}
          </div>
        )}
      </section>

      <section className="py-16 bg-slate-900 text-white mt-16">
        <div className="max-w-6xl mx-auto px-4">
          <div className="grid md:grid-cols-3 gap-8">
            <div>
              <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
                <MapPin className="w-5 h-5 text-amber-400" />
                Location
              </h3>
              <p className="text-slate-300">123 Food Street, Restaurant District, City 12345</p>
            </div>
            <div>
              <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
                <Phone className="w-5 h-5 text-amber-400" />
                Contact
              </h3>
              <p className="text-slate-300">(555) 123-4567</p>
              <p className="text-slate-300">hello@easybite.com</p>
            </div>
            <div>
              <h3 className="text-lg font-semibold mb-3 flex items-center gap-2">
                <Clock className="w-5 h-5 text-amber-400" />
                Hours
              </h3>
              <p className="text-slate-300">Mon-Thu: 11am - 10pm</p>
              <p className="text-slate-300">Fri-Sun: 11am - 11pm</p>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}
