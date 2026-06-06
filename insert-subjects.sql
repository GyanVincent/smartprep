-- ============================================
-- Insert Subjects for SmartPrep
-- Run this in your Supabase SQL Editor after the main schema
-- ============================================

-- L200 Second Semester
INSERT INTO public.subjects (name, code, level, semester, description, color, icon) VALUES
('Computer Organisation and Technology', 'COT201', 'L200', 2, 'Study of computer architecture, organization, and hardware-software interface', '#0EA5E9', 'Cpu'),
('Multi Media Technology', 'MMT201', 'L200', 2, 'Design and development of multimedia applications and systems', '#8B5CF6', 'Image'),
('Data Structures and Algorithms', 'DSA201', 'L200', 2, 'Fundamental data structures and algorithmic problem-solving techniques', '#EF4444', 'Code'),
('Entrepreneurship for IT Specialist', 'ENT201', 'L200', 2, 'Business principles and startup strategies for IT professionals', '#F59E0B', 'Briefcase')
ON CONFLICT (code) DO NOTHING;

-- L200 First Semester
INSERT INTO public.subjects (name, code, level, semester, description, color, icon) VALUES
('Database Management System', 'DBMS200', 'L200', 1, 'Design, implementation, and management of database systems', '#10B981', 'Database'),
('Software Engineering Design', 'SED200', 'L200', 1, 'Principles and practices of software design and engineering', '#3B82F6', 'Layers'),
('Operating System', 'OS200', 'L200', 1, 'Operating system concepts, processes, memory management, and file systems', '#6366F1', 'Server'),
('Mobile App', 'MA200', 'L200', 1, 'Mobile application development for iOS and Android platforms', '#EC4899', 'Smartphone'),
('Web Design', 'WD200', 'L200', 1, 'Modern web design principles, HTML, CSS, and responsive layouts', '#14B8A6', 'Globe'),
('Networking', 'NET200', 'L200', 1, 'Computer networking fundamentals, protocols, and network security', '#F97316', 'Network'),
('Analytical Reading', 'AR200', 'L200', 1, 'Critical reading and analysis of technical documentation', '#84CC16', 'BookOpen')
ON CONFLICT (code) DO NOTHING;

-- L100 First Semester
INSERT INTO public.subjects (name, code, level, semester, description, color, icon) VALUES
('Computer Application packages', 'CAP100', 'L100', 1, 'Productivity software including office suites and presentation tools', '#06B6D4', 'FileText'),
('Fundamentals of computing', 'FC100', 'L100', 1, 'Introduction to computer science and basic computing concepts', '#0EA5E9', 'Monitor'),
('Computer Ethics', 'CE100', 'L100', 1, 'Ethical issues in computing, privacy, and professional responsibility', '#64748B', 'Scale'),
('Principles of programming', 'PP100', 'L100', 1, 'Fundamental programming concepts and problem-solving methodologies', '#EF4444', 'Terminal'),
('Communication Skills', 'CS100', 'L100', 1, 'Technical communication and presentation skills for IT professionals', '#8B5CF6', 'MessageSquare'),
('Information System', 'IS100', 'L100', 1, 'Introduction to information systems and their role in organizations', '#10B981', 'Server')
ON CONFLICT (code) DO NOTHING;

-- L100 Second Semester
INSERT INTO public.subjects (name, code, level, semester, description, color, icon) VALUES
('Computer Hardware', 'CH100', 'L100', 2, 'Computer hardware components, assembly, and maintenance', '#F59E0B', 'Cpu'),
('Programming with C++', 'CPP100', 'L100', 2, 'C++ programming language fundamentals and object-oriented concepts', '#3B82F6', 'Code2'),
('Digital Electronics Design', 'DED100', 'L100', 2, 'Digital logic circuits and electronic design principles', '#EC4899', 'Zap'),
('System Analysis and design', 'SAD100', 'L100', 2, 'Systems analysis methodologies and design principles', '#14B8A6', 'GitBranch'),
('Statistics', 'STAT100', 'L100', 2, 'Statistical methods and data analysis for computing applications', '#F97316', 'BarChart'),
('Academic Writing', 'AW100', 'L100', 2, 'Academic writing skills and research documentation', '#84CC16', 'PenTool')
ON CONFLICT (code) DO NOTHING;
