import '../models/event.dart';

final List<Event> mockEvents = [
  const Event(
    id: 'e1',
    title: 'Live Summer Music Festival',
    description:
        'Join us for an unforgettable evening of live rock and indie music featuring top local and international bands.',
    date: 'Aug 15, 2026',
    time: '6:00 PM',
    location: 'Central Park Amphitheater, NY',
    price: 49.99,
    imageUrl:
        'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?q=80&w=800',
    category: 'Music',
  ),
  const Event(
    id: 'e2',
    title: 'Global Tech Innovation Summit',
    description:
        'Explore the future of Artificial Intelligence, Mobile App Development, and Cloud Solutions with industry leaders.',
    date: 'Sep 10, 2026',
    time: '9:00 AM',
    location: 'Convention Center, San Francisco',
    price: 120.00,
    imageUrl:
        'https://images.unsplash.com/photo-1540575467063-178a50c2df87?q=80&w=800',
    category: 'Tech',
  ),
  const Event(
    id: 'e3',
    title: 'Championship Basketball Final',
    description:
        'Witness the grand finale match between top league teams competing for the ultimate trophy.',
    date: 'Oct 05, 2026',
    time: '7:30 PM',
    location: 'Metro Indoor Arena, Chicago',
    price: 75.50,
    imageUrl:
        'https://images.unsplash.com/photo-1546519638-68e109498ffc?q=80&w=800',
    category: 'Sports',
  ),
  const Event(
    id: 'e4',
    title: 'UI/UX Design Masterclass',
    description:
        'A hands-on workshop covering mobile design systems, prototyping, and accessibility principles.',
    date: 'Nov 12, 2026',
    time: '1:00 PM',
    location: 'Design Hub, Austin, TX',
    price: 35.00,
    imageUrl:
        'https://images.unsplash.com/photo-1531403009284-440f080d1e12?q=80&w=800',
    category: 'Workshop',
  ),
];
