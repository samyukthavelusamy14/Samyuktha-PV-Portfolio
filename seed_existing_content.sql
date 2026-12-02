-- Run once in Supabase SQL Editor after creating public.portfolio_items.
-- Safe to run again: existing rows with the same item_type + title are skipped.
insert into public.portfolio_items
  (item_type, title, description, issuer, item_date, verification_url)
select s.item_type, s.title, s.description, s.issuer, s.item_date, s.verification_url
from (values
  ('certificate', 'AI Fundamentals', 'Online course completion', 'Google · Coursera', 'Aug 14, 2026', 'https://coursera.org/verify/1V2WR3KRNMWF'),
  ('certificate', 'Canva Design Fundamentals', 'Online course completion', 'Coursera', 'Oct 20, 2026', 'https://coursera.org/verify/JDSDSTJQ2NTI'),
  ('certificate', 'Digital Marketing Webinar', 'Webinar participation', 'Brand Monk Academy', 'Oct 26, 2026', null),
  ('certificate', 'Data Analytics Webinar', 'Webinar participation', 'Brand Monk Academy', 'Nov 6, 2026', null),
  ('certificate', 'IEEE Xplore: Search Strategies to Supercharge Your Research Experience', 'Webinar participation', 'IEEE', 'Nov 15, 2026', null),
  ('certificate', 'Puzzle Mania – The Ultimate Brain Challenge 2026', '44/50 (88%) · First Class with Distinction', 'Arivu Nest Research and Development Center', '2026', null),
  ('certificate', 'National-Level Online Quiz Competition 2026', 'Introduction to Computer Science and Basic Computer Knowledge · 46/50 (92%) · Distinction with Honor', 'Arivu Nest Research and Development Center', 'Nov 25, 2026', null),
  ('activity', 'Student Coordinator', 'Odyssey 3.0', 'KGISL Institute of Technology', 'Apr 10, 2026', null),
  ('activity', 'Committee Member & Master of Ceremonies (MC)', 'IDEAVATE’26 Ideathon', 'ISTE Student Chapter', 'Oct 9, 2026', null),
  ('activity', 'NSS Volunteer', 'Walkathon 2026', 'NSS', 'Oct 17, 2026', null)
) as s(item_type, title, description, issuer, item_date, verification_url)
where not exists (
  select 1 from public.portfolio_items p
  where p.item_type = s.item_type and p.title = s.title
);
