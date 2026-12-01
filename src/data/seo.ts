// Central SEO copy: title, description and keywords for every public page.
// Titles stay under about 60 characters and descriptions under about 160. Edit here to change search listings.
export const SITE_URL = 'https://academy.vtiaraclinic.com';
export const BRAND = 'VTIARA Training Academy';

const BASE_KEYWORDS = ['VTIARA Training Academy', 'VTIARA Hair & Skin Clinic', 'clinic staff training Bangalore', 'dermatology clinic training', 'healthcare training Bangalore'];

export interface PageSeo { title: string; description: string; keywords: string[] }

export const PAGE_SEO: Record<string, PageSeo> = {
  home: {
    title: 'Clinic Staff Training in Bangalore | VTIARA Training Academy',
    description: 'Role-based training for hair and skin clinic teams in Bangalore: nurses, skin therapists, front desk and more. Learn online or at the academy and earn a verified certificate.',
    keywords: [...BASE_KEYWORDS, 'skin therapist course Bangalore', 'staff nurse training dermatology', 'clinic front desk training', 'hair and skin clinic jobs', 'verified training certificate'],
  },
  courses: {
    title: 'Courses for Clinic Roles | VTIARA Training Academy',
    description: 'Browse VTIARA courses: Common Core, Skin Therapist, Staff Nurse, Housekeeping and Telecaller training, with online, academy and supervised practice in Bangalore.',
    keywords: [...BASE_KEYWORDS, 'clinic courses Bangalore', 'role-based training', 'Common Core training', 'skin and hair therapist training', 'nurse training dermatology'],
  },
  enquire: {
    title: 'Enquire or Book a Counselling Call | VTIARA Academy',
    description: 'Ask about VTIARA Training Academy courses, fees and upcoming batches in Bangalore. Send an enquiry, message us on WhatsApp or book a free counselling call.',
    keywords: ['VTIARA Academy enquiry', 'clinic training fees Bangalore', 'course batches Bangalore', 'counselling call', 'training academy WhatsApp'],
  },
  verify: {
    title: 'Verify a Certificate | VTIARA Training Academy',
    description: 'Check a VTIARA Training Academy certificate by ID or QR code. Shows the name, course, dates and whether it is valid. Nothing else is shared.',
    keywords: ['verify certificate', 'VTIARA certificate verification', 'certificate check QR code', 'training certificate validity'],
  },
  privacy: {
    title: 'Privacy Policy | VTIARA Training Academy',
    description: 'How VTIARA Training Academy collects, uses and protects learner and enquiry information.',
    keywords: ['privacy policy', 'VTIARA Academy data protection'],
  },
  terms: {
    title: 'Terms and Conditions | VTIARA Training Academy',
    description: 'Terms for using the VTIARA Training Academy platform and courses.',
    keywords: ['terms and conditions', 'VTIARA Academy terms'],
  },
  certificateTerms: {
    title: 'Certificate Terms | VTIARA Training Academy',
    description: 'What a VTIARA Training Academy certificate covers and does not cover, how long it stays valid and how it is verified.',
    keywords: ['certificate terms', 'certificate validity', 'VTIARA certificate'],
  },
};

// Per-course titles, descriptions and keywords (keyed by course slug). Courses not listed here fall back to their own data.
export const COURSE_SEO: Record<string, PageSeo> = {
  'common-core': {
    title: 'Common Core Training (16 Hours) | VTIARA Academy',
    description: 'The 16-hour foundation for every VTIARA role: values, patient communication, hygiene and infection control, consent, privacy and emergency awareness. Certificate included.',
    keywords: [...BASE_KEYWORDS, 'common core training', 'infection control training', 'hand hygiene training', 'patient consent and privacy training', 'basic fire and emergency training', 'new staff induction clinic'],
  },
  'skin-therapist': {
    title: 'Skin Therapist Course in Bangalore | VTIARA Academy',
    description: 'An 8-week, 280-hour skin and hair therapist programme with supervised practice, Level 1 exams and a verified certificate. Train for a safe, consistent career in a clinic.',
    keywords: [...BASE_KEYWORDS, 'skin therapist course Bangalore', 'hair therapist training', 'trichology assistant course', 'dermatology clinic therapist', 'skin and hair therapist certificate', 'clinic therapist jobs Bangalore'],
  },
  'staff-nurse': {
    title: 'Staff Nurse Training for Dermatology Clinics | VTIARA',
    description: 'A 94-hour programme for registered nurses in a hair and skin clinic: sterility, medicines, emergencies and documentation, with a verified certificate.',
    keywords: [...BASE_KEYWORDS, 'staff nurse training dermatology', 'clinic nurse course Bangalore', 'aseptic technique training', 'medicine handling nurses', 'dermatology nurse certificate'],
  },
  housekeeping: {
    title: 'Clinic Housekeeping Training (36 Hours) | VTIARA',
    description: 'A 6-day, 36-hour programme on cleaning routines, chemical safety and biomedical waste handling for clinic housekeeping teams in Bangalore.',
    keywords: [...BASE_KEYWORDS, 'clinic housekeeping training', 'biomedical waste handling training', 'hospital housekeeping course Bangalore', 'cleaning and disinfection training', 'chemical safety training'],
  },
  telecaller: {
    title: 'Clinic Telecaller Training (74 Hours) | VTIARA Academy',
    description: 'A 2-week, 74-hour programme in listening, accurate information, clean data entry and legal compliance for clinic telecallers and patient care callers.',
    keywords: [...BASE_KEYWORDS, 'telecaller training clinic', 'healthcare telecaller course Bangalore', 'patient care calling skills', 'call centre training healthcare', 'lead handling and data entry training'],
  },
  dermatologist: {
    title: 'Dermatologist Onboarding (Coming Soon) | VTIARA Academy',
    description: 'Clinical onboarding for VTIARA dermatologists. Coming soon. Enquire to be told when it opens.',
    keywords: [...BASE_KEYWORDS, 'dermatologist onboarding', 'dermatology clinic training'],
  },
  'front-desk': {
    title: 'Front Desk Training (Coming Soon) | VTIARA Academy',
    description: 'Reception, scheduling and patient-experience standards for clinic front desk teams. Coming soon. Enquire to be told when it opens.',
    keywords: [...BASE_KEYWORDS, 'clinic front desk training', 'receptionist course Bangalore', 'patient experience training'],
  },
  'branch-manager': {
    title: 'Branch Manager Training (Coming Soon) | VTIARA Academy',
    description: 'Operations, compliance and team leadership for clinic branch managers. Coming soon. Enquire to be told when it opens.',
    keywords: [...BASE_KEYWORDS, 'clinic branch manager training', 'healthcare operations training', 'team leadership training'],
  },
};

// Structured data (JSON-LD) so search engines understand the organisation and each course.
export const ORG_LD = {
  '@context': 'https://schema.org',
  '@type': 'EducationalOrganization',
  name: BRAND,
  url: SITE_URL,
  logo: `${SITE_URL}/favicon-512.png`,
  description: 'Role-based training and verified certificates for the teams of VTIARA Hair & Skin Clinic, Bangalore.',
  parentOrganization: { '@type': 'MedicalClinic', name: 'VTIARA Hair & Skin Clinic', areaServed: 'Bangalore' },
  areaServed: { '@type': 'City', name: 'Bangalore' },
};

export function courseLd(c: { slug: string; title: string; short_description: string | null; duration_hours?: number | null }) {
  return {
    '@context': 'https://schema.org',
    '@type': 'Course',
    name: c.title,
    description: COURSE_SEO[c.slug]?.description ?? c.short_description ?? c.title,
    url: `${SITE_URL}/courses/${c.slug}`,
    provider: { '@type': 'EducationalOrganization', name: BRAND, url: SITE_URL },
    ...(c.duration_hours ? { timeRequired: `PT${c.duration_hours}H` } : {}),
  };
}
