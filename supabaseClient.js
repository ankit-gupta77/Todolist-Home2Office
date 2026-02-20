
import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js/+esm'

const supabaseUrl = 'https://chqbzymzxbwbujcmuxda.supabase.co'
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNocWJ6eW16eGJ3YnVqY211eGRhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE0ODkxODUsImV4cCI6MjA4NzA2NTE4NX0.0y67gs7AyL9xDCV9sxVDWd6YhveUMl5BaxwXen3Tg8U'

const supabase = createClient(supabaseUrl, supabaseKey)

// Export for module usage
export { supabase }

// Attach to window for non-module script usage (fallback)
window.supabase = supabase
