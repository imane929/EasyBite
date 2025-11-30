import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export type Database = {
  public: {
    Tables: {
      menu_categories: {
        Row: {
          id: string;
          name: string;
          description: string | null;
          icon: string | null;
          display_order: number;
          created_at: string;
        };
      };
      menu_items: {
        Row: {
          id: string;
          category_id: string;
          name: string;
          description: string | null;
          price: number;
          image_url: string | null;
          available: boolean;
          vegetarian: boolean;
          spicy_level: number;
          created_at: string;
          updated_at: string;
        };
      };
      reservations: {
        Row: {
          id: string;
          user_id: string;
          guest_name: string;
          guest_email: string;
          guest_phone: string;
          party_size: number;
          reservation_date: string;
          reservation_time: string;
          special_requests: string | null;
          status: string;
          created_at: string;
          updated_at: string;
        };
      };
      orders: {
        Row: {
          id: string;
          user_id: string;
          order_number: string;
          customer_name: string;
          customer_email: string;
          customer_phone: string;
          delivery_address: string | null;
          order_type: string;
          status: string;
          total_price: number;
          special_instructions: string | null;
          created_at: string;
          updated_at: string;
        };
      };
      order_items: {
        Row: {
          id: string;
          order_id: string;
          menu_item_id: string;
          quantity: number;
          price_at_order: number;
          special_instructions: string | null;
          created_at: string;
        };
      };
      reviews: {
        Row: {
          id: string;
          user_id: string;
          menu_item_id: string;
          rating: number;
          comment: string | null;
          created_at: string;
          updated_at: string;
        };
      };
    };
  };
};
