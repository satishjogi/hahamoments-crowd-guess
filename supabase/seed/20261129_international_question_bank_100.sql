-- Hahamoments: initial international question bank (100 questions).
-- Safe to run more than once. All questions are inserted as DRAFTS.
-- This does not alter today's published challenge or change RLS policies.
begin;

with seed(prompt, options, category, region_tags) as (
values
  ('Which Malaysian breakfast would you choose?', jsonb_build_array('Nasi lemak', 'Roti canai'), 'Food & Culture', array['Malaysia', 'Southeast Asia']::text[]),
  ('For a weekend in Malaysia, where would you rather go?', jsonb_build_array('A cool Cameron Highlands getaway', 'A sunny Langkawi escape'), 'Travel & Places', array['Malaysia']::text[]),
  ('Which drink would you reach for on a hot afternoon?', jsonb_build_array('Iced kopi', 'Teh tarik'), 'Food & Culture', array['Malaysia', 'Southeast Asia']::text[]),
  ('Which hawker-style meal sounds better tonight?', jsonb_build_array('Char kway teow', 'Chicken rice'), 'Food & Culture', array['Malaysia', 'Singapore']::text[]),
  ('Which would you rather explore on a free day in KL?', jsonb_build_array('The lively streets of Bukit Bintang', 'The cafés and shops around Bangsar'), 'Travel & Places', array['Malaysia']::text[]),
  ('A perfect Malaysian evening means…', jsonb_build_array('Street food with friends', 'A relaxed meal somewhere quiet'), 'Lifestyle', array['Malaysia']::text[]),
  ('Which local dessert would you pick?', jsonb_build_array('Cendol', 'Ais kacang'), 'Food & Culture', array['Malaysia', 'Southeast Asia']::text[]),
  ('For a short escape, what sounds better?', jsonb_build_array('Penang food and heritage', 'Sabah nature and scenery'), 'Travel & Places', array['Malaysia']::text[]),
  ('Which Malaysian festive open-house treat would you reach for first?', jsonb_build_array('Kuih raya', 'Satay'), 'Food & Culture', array['Malaysia']::text[]),
  ('Which city view would you rather wake up to?', jsonb_build_array('KL skyline', 'A quiet seaside town'), 'Travel & Places', array['Malaysia']::text[]),
  ('Which Japanese food would you choose for dinner?', jsonb_build_array('Sushi', 'Ramen'), 'Food & Culture', array['Japan', 'East Asia']::text[]),
  ('Your ideal first visit to Japan?', jsonb_build_array('Tokyo city adventure', 'Kyoto cultural escape'), 'Travel & Places', array['Japan', 'East Asia']::text[]),
  ('Which Korean food sounds better right now?', jsonb_build_array('Korean fried chicken', 'Bibimbap'), 'Food & Culture', array['South Korea', 'East Asia']::text[]),
  ('Which night-market experience would you choose?', jsonb_build_array('Taipei street-food stalls', 'Bangkok night markets'), 'Travel & Places', array['Taiwan', 'Thailand', 'East Asia', 'Southeast Asia']::text[]),
  ('Which Southeast Asian island escape sounds best?', jsonb_build_array('Bali', 'Phuket'), 'Travel & Places', array['Indonesia', 'Thailand', 'Southeast Asia']::text[]),
  ('Which would you rather try in Vietnam?', jsonb_build_array('A bowl of pho', 'A bánh mì from a street stall'), 'Food & Culture', array['Vietnam', 'Southeast Asia']::text[]),
  ('Which city would you choose for a food weekend?', jsonb_build_array('Singapore', 'Bangkok'), 'Travel & Places', array['Singapore', 'Thailand', 'Southeast Asia']::text[]),
  ('Which Indian comfort food would you pick?', jsonb_build_array('Masala dosa', 'Butter paneer with naan'), 'Food & Culture', array['India', 'South Asia']::text[]),
  ('Which view would make the better holiday photo?', jsonb_build_array('Mount Fuji in spring', 'Seoul at night'), 'Travel & Places', array['Japan', 'South Korea', 'East Asia']::text[]),
  ('Which Asian train journey sounds more exciting?', jsonb_build_array('Japan''s scenic rail routes', 'A mountain train through Sri Lanka'), 'Travel & Places', array['Japan', 'Sri Lanka', 'Asia']::text[]),
  ('For a long-haul holiday, what would you choose?', jsonb_build_array('A European city-hopping trip', 'A tropical island stay'), 'Travel & Places', array['Europe', 'Global']::text[]),
  ('Which European city break sounds better?', jsonb_build_array('Paris', 'Rome'), 'Travel & Places', array['Europe']::text[]),
  ('Which landmark would you most like to see in person?', jsonb_build_array('The Great Wall of China', 'The Pyramids of Giza'), 'Travel & Places', array['China', 'Egypt', 'East Asia', 'Africa']::text[]),
  ('Which kind of holiday feels more rewarding?', jsonb_build_array('Exploring a new city every day', 'Staying in one place and taking it slowly'), 'Travel & Places', array['Global']::text[]),
  ('Which landscape would you rather explore?', jsonb_build_array('Iceland''s dramatic scenery', 'New Zealand''s mountains and lakes'), 'Travel & Places', array['Europe', 'Oceania']::text[]),
  ('Which travel companion makes the best trip?', jsonb_build_array('A close friend', 'A family member'), 'Lifestyle', array['Global']::text[]),
  ('Which would you pack first for a trip?', jsonb_build_array('A camera', 'A good pair of walking shoes'), 'Lifestyle', array['Global']::text[]),
  ('Which holiday plan sounds more appealing?', jsonb_build_array('A carefully planned itinerary', 'A spontaneous adventure'), 'Travel & Places', array['Global']::text[]),
  ('Which accommodation would you choose?', jsonb_build_array('A boutique city hotel', 'A cosy cabin surrounded by nature'), 'Travel & Places', array['Global']::text[]),
  ('Which sunrise would you rather experience?', jsonb_build_array('Over the ocean', 'Above the mountains'), 'Travel & Places', array['Global']::text[]),
  ('Your ideal slow morning starts with…', jsonb_build_array('Coffee and a book', 'A long brunch'), 'Lifestyle', array['Global']::text[]),
  ('Which weekend plan sounds better?', jsonb_build_array('A full day out exploring', 'A relaxed day with no plans'), 'Lifestyle', array['Global']::text[]),
  ('When choosing a restaurant, what matters more?', jsonb_build_array('A memorable atmosphere', 'Excellent food'), 'Food & Culture', array['Global']::text[]),
  ('Which dinner plan would you prefer?', jsonb_build_array('Cooking something new at home', 'Trying a restaurant you''ve never visited'), 'Lifestyle', array['Global']::text[]),
  ('Which would make a better everyday companion?', jsonb_build_array('A dog', 'A cat'), 'Lifestyle', array['Global']::text[]),
  ('Which work setting helps you focus more?', jsonb_build_array('A quiet home workspace', 'A lively café'), 'Lifestyle', array['Global']::text[]),
  ('Which small luxury would you choose?', jsonb_build_array('A great coffee every morning', 'A relaxing massage now and then'), 'Lifestyle', array['Global']::text[]),
  ('Which would you rather receive as a gift?', jsonb_build_array('A thoughtful experience', 'Something useful that lasts'), 'Lifestyle', array['Global']::text[]),
  ('Which sounds like a better way to spend a rainy day?', jsonb_build_array('Watching films under a blanket', 'Reading somewhere cosy'), 'Lifestyle', array['Global']::text[]),
  ('Which would you rather switch off for a week?', jsonb_build_array('Social media', 'Streaming platforms'), 'Technology', array['Global']::text[]),
  ('Which would you rather have more of?', jsonb_build_array('Extra free time', 'Extra energy'), 'Lifestyle', array['Global']::text[]),
  ('Which film night would you choose?', jsonb_build_array('A clever mystery', 'A big adventure film'), 'Entertainment', array['Global']::text[]),
  ('Which series format do you prefer?', jsonb_build_array('A short series you can finish quickly', 'A long series with many seasons'), 'Entertainment', array['Global']::text[]),
  ('Which live event would you rather attend?', jsonb_build_array('A music festival', 'A major sports final'), 'Entertainment', array['Global']::text[]),
  ('Which music experience sounds better?', jsonb_build_array('A small live gig', 'A huge stadium concert'), 'Entertainment', array['Global']::text[]),
  ('Which kind of story keeps you hooked?', jsonb_build_array('A surprising plot twist', 'A deeply relatable character'), 'Entertainment', array['Global']::text[]),
  ('Which animation style would you choose for a movie night?', jsonb_build_array('Hand-drawn animation', 'Modern 3D animation'), 'Entertainment', array['Global']::text[]),
  ('Which game night would you pick?', jsonb_build_array('Board games with friends', 'Co-operative video games'), 'Entertainment', array['Global']::text[]),
  ('Which would you rather watch?', jsonb_build_array('A travel documentary', 'A true-story drama'), 'Entertainment', array['Global']::text[]),
  ('Which creative skill would you most like to learn?', jsonb_build_array('Photography', 'Playing a musical instrument'), 'Lifestyle', array['Global']::text[]),
  ('Which fictional setting would you visit for a day?', jsonb_build_array('A magical fantasy kingdom', 'A futuristic space city'), 'Entertainment', array['Global']::text[]),
  ('Which phone feature matters more in daily life?', jsonb_build_array('A great camera', 'Long battery life'), 'Technology', array['Global']::text[]),
  ('Which technology would you most like to see improve?', jsonb_build_array('Real-time language translation', 'Helpful personal AI assistants'), 'Technology', array['Global']::text[]),
  ('Which device would you rather upgrade first?', jsonb_build_array('Your phone', 'Your laptop'), 'Technology', array['Global']::text[]),
  ('Which digital habit would you like to reduce?', jsonb_build_array('Checking notifications', 'Endless scrolling'), 'Lifestyle', array['Global']::text[]),
  ('Which would make daily travel easier?', jsonb_build_array('Smarter public transport', 'More walkable neighbourhoods'), 'Technology', array['Global']::text[]),
  ('Which future innovation sounds more exciting?', jsonb_build_array('Affordable home robots', 'Cleaner, faster public transport'), 'Technology', array['Global']::text[]),
  ('Which would you rather use for navigation?', jsonb_build_array('A map with a planned route', 'Exploring and finding your way as you go'), 'Technology', array['Global']::text[]),
  ('Which online content do you usually enjoy more?', jsonb_build_array('Short funny videos', 'Long-form explainers'), 'Entertainment', array['Global']::text[]),
  ('Which would you rather create?', jsonb_build_array('A useful website or app', 'A popular video channel'), 'Technology', array['Global']::text[]),
  ('Which everyday task would you happily automate?', jsonb_build_array('Household cleaning', 'Organising schedules and reminders'), 'Technology', array['Global']::text[]),
  ('If you could instantly master one skill…', jsonb_build_array('Speak several languages', 'Play several instruments'), 'Random & Fun', array['Global']::text[]),
  ('Which superpower would you borrow?', jsonb_build_array('The power to fly', 'The ability to pause time'), 'Random & Fun', array['Global']::text[]),
  ('Which unusual home would you choose?', jsonb_build_array('A treehouse in the forest', 'A glass house by the sea'), 'Random & Fun', array['Global']::text[]),
  ('Which fictional ability would be more useful?', jsonb_build_array('Remember everything you read', 'Learn any skill very quickly'), 'Random & Fun', array['Global']::text[]),
  ('Which would you rather explore?', jsonb_build_array('The deepest parts of the ocean', 'The far reaches of space'), 'Random & Fun', array['Global']::text[]),
  ('Which imaginary companion would you choose?', jsonb_build_array('A tiny helpful robot', 'A talking animal'), 'Random & Fun', array['Global']::text[]),
  ('Which would you rather be able to do?', jsonb_build_array('Understand every language', 'Communicate with animals'), 'Random & Fun', array['Global']::text[]),
  ('Which surprise would make your day?', jsonb_build_array('An unexpected day off', 'An unexpected trip'), 'Random & Fun', array['Global']::text[]),
  ('Which would you choose for a year?', jsonb_build_array('Live near the beach', 'Live near the mountains'), 'Random & Fun', array['Global']::text[]),
  ('Which time period would you visit for one day?', jsonb_build_array('A historical ancient city', 'A future city 100 years from now'), 'Random & Fun', array['Global']::text[]),
  ('Which challenge sounds more fun?', jsonb_build_array('A creative building challenge', 'A puzzle-solving challenge'), 'Random & Fun', array['Global']::text[]),
  ('Which would you rather have at home?', jsonb_build_array('A room dedicated to books', 'A room dedicated to games and films'), 'Lifestyle', array['Global']::text[]),
  ('Which would you choose for a completely free Saturday?', jsonb_build_array('Learn something new', 'Revisit a favourite hobby'), 'Lifestyle', array['Global']::text[]),
  ('Which weather makes you feel most cheerful?', jsonb_build_array('Cool and breezy', 'Warm and sunny'), 'Lifestyle', array['Global']::text[]),
  ('Which would you rather do with friends?', jsonb_build_array('Plan a themed dinner', 'Go on an unplanned day trip'), 'Lifestyle', array['Global']::text[]),
  ('Which is more satisfying?', jsonb_build_array('Finishing a difficult project', 'Discovering something completely new'), 'Lifestyle', array['Global']::text[]),
  ('Which would you rather keep as a souvenir?', jsonb_build_array('A photo from the trip', 'A small object from a local market'), 'Travel & Places', array['Global']::text[]),
  ('Which kind of museum would you visit first?', jsonb_build_array('Art and design', 'Science and technology'), 'Travel & Places', array['Global']::text[]),
  ('Which outdoor activity sounds better?', jsonb_build_array('A forest hike', 'A coastal walk'), 'Lifestyle', array['Global']::text[]),
  ('Which would you rather try once?', jsonb_build_array('A cooking class in another country', 'A traditional craft workshop'), 'Travel & Places', array['Global']::text[]),
  ('Which would make a better group outing?', jsonb_build_array('An escape room', 'A food trail around town'), 'Lifestyle', array['Global']::text[]),
  ('Which would you choose for a special celebration?', jsonb_build_array('A lively party', 'A small dinner with close friends'), 'Lifestyle', array['Global']::text[]),
  ('Which everyday convenience would you value more?', jsonb_build_array('A shorter commute', 'A shorter queue everywhere'), 'Random & Fun', array['Global']::text[]),
  ('Which would you rather have for a month?', jsonb_build_array('A personal chef', 'A personal travel planner'), 'Random & Fun', array['Global']::text[]),
  ('Which would you choose for your next home?', jsonb_build_array('A compact city apartment', 'A spacious home outside the city'), 'Lifestyle', array['Global']::text[]),
  ('Which is the better way to discover a city?', jsonb_build_array('Walking through neighbourhoods', 'Using public transport and covering more ground'), 'Travel & Places', array['Global']::text[]),
  ('Which meal would you happily eat at any time of day?', jsonb_build_array('Noodles', 'A sandwich or wrap'), 'Food & Culture', array['Global']::text[]),
  ('Which flavour profile do you usually prefer?', jsonb_build_array('Sweet and creamy', 'Savoury and spicy'), 'Food & Culture', array['Global']::text[]),
  ('Which dessert would you choose?', jsonb_build_array('Cheesecake', 'Ice cream'), 'Food & Culture', array['Global']::text[]),
  ('Which breakfast style sounds better?', jsonb_build_array('A savoury breakfast', 'A sweet breakfast'), 'Food & Culture', array['Global']::text[]),
  ('Which shared-food experience is more fun?', jsonb_build_array('A hotpot meal', 'A barbecue with friends'), 'Food & Culture', array['Global']::text[]),
  ('Which would you rather explore at a market?', jsonb_build_array('Local snacks and street food', 'Handmade crafts and vintage finds'), 'Travel & Places', array['Global']::text[]),
  ('Which cuisine would you like to explore more?', jsonb_build_array('Mexican', 'Middle Eastern'), 'Food & Culture', array['Americas', 'Middle East']::text[]),
  ('Which picnic menu sounds better?', jsonb_build_array('Fresh fruit, pastries and cheese', 'Sandwiches, snacks and iced drinks'), 'Food & Culture', array['Global']::text[]),
  ('Which would you rather learn to cook well?', jsonb_build_array('A great noodle dish', 'A perfect homemade pizza'), 'Food & Culture', array['Global']::text[]),
  ('Which restaurant atmosphere do you prefer?', jsonb_build_array('Bustling and full of energy', 'Quiet and intimate'), 'Food & Culture', array['Global']::text[]),
  ('Which would you choose for a day of discovery?', jsonb_build_array('A historic old town', 'A modern architecture district'), 'Travel & Places', array['Global']::text[]),
  ('Which natural wonder would you most like to visit?', jsonb_build_array('A vast desert under the stars', 'A rainforest full of wildlife'), 'Travel & Places', array['Africa', 'Middle East', 'Global']::text[]),
  ('Which kind of trip would you remember most?', jsonb_build_array('A journey by train', 'A road trip with friends'), 'Travel & Places', array['Global']::text[])
)
insert into public.questions (prompt, options, category, region_tags, status, published_at)
select s.prompt, s.options, s.category, s.region_tags, 'draft', null
from seed s
where not exists (
  select 1 from public.questions q where q.prompt = s.prompt
);

commit;

-- Verification: expected total is up to 100 new rows; existing matching
-- prompts are skipped, making this script safe to run again.
select category, count(*) as draft_questions
from public.questions
where status = 'draft'
group by category
order by category;

select count(*) as total_questions_in_bank
from public.questions;
