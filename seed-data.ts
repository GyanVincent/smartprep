import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';
dotenv.config();

const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY === 'your-service-role-key' 
  ? process.env.SUPABASE_PUBLISHABLE_KEY 
  : process.env.SUPABASE_SERVICE_ROLE_KEY;

if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
  console.error('Missing environment variables');
  process.exit(1);
}

const supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);

const subjects = [
  { name: 'Computer Science', code: 'CS101', description: 'Introduction to Computer Science', color: '#0EA5E9', icon: 'Cpu' },
  { name: 'Mathematics', code: 'MATH201', description: 'Calculus and Linear Algebra', color: '#8B5CF6', icon: 'Calculator' },
  { name: 'Physics', code: 'PHYS101', description: 'General Physics', color: '#F59E0B', icon: 'Zap' }
];

async function seed() {
  console.log('Checking for existing subjects...');
  const { data: existingSubjects } = await supabase.from('subjects').select('id, name');
  
  if (existingSubjects && existingSubjects.length > 0) {
    console.log(`Found ${existingSubjects.length} subjects. Skipping seed.`);
    return;
  }

  console.log('Seeding subjects...');
  const { data: insertedSubjects, error: sError } = await supabase.from('subjects').insert(subjects).select();
  
  if (sError) {
    console.error('Error seeding subjects:', sError);
    return;
  }

  console.log(`Inserted ${insertedSubjects.length} subjects.`);

  const topics = [
    { subject_id: insertedSubjects[0].id, name: 'Data Structures', description: 'Arrays, Lists, Stacks, Queues', order_index: 0 },
    { subject_id: insertedSubjects[0].id, name: 'Algorithms', description: 'Sorting, Searching, Complexity', order_index: 1 },
    { subject_id: insertedSubjects[1].id, name: 'Calculus', description: 'Limits, Derivatives, Integrals', order_index: 0 },
    { subject_id: insertedSubjects[2].id, name: 'Mechanics', description: 'Motion, Forces, Energy', order_index: 0 }
  ];

  console.log('Seeding topics...');
  const { error: tError } = await supabase.from('topics').insert(topics);
  
  if (tError) {
    console.error('Error seeding topics:', tError);
    return;
  }

  console.log('Seeding completed successfully!');
}

seed().catch(console.error);
