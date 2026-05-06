class Project {
  final String title;
  final String description;
  final String imageUrl;
  final List<String> tags;
  final String? githubUrl;
  final String? liveUrl;

  Project({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.tags,
    this.githubUrl,
    this.liveUrl,
  });
}

final List<Project> projects = [
  Project(
    title: "E-Wallet Application",
    description: "Developed a full-stack digital wallet using Spring Boot and React.js for secure transactions, balance management, and transaction history.",
    imageUrl: "https://images.unsplash.com/photo-1563986768609-322da13575f3?w=800&q=80",
    tags: ["Spring Boot", "React.js", "MySQL", "REST API"],
    githubUrl: "https://github.com/melroythomasmathias",
  ),
  Project(
    title: "Online Laundry Services",
    description: "Built a PHP web platform with user, worker, and delivery modules, supporting authentication and order tracking.",
    imageUrl: "https://images.unsplash.com/photo-1545173168-9f1947eebb7f?w=800&q=80",
    tags: ["PHP", "MySQL", "JavaScript", "HTML/CSS"],
    githubUrl: "https://github.com/melroythomasmathias",
  ),
  Project(
    title: "Movie Ticket Booking",
    description: "Created a real-time booking app using Firebase with seat selection and instant confirmation.",
    imageUrl: "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=800&q=80",
    tags: ["Flutter", "Firebase", "Realtime DB"],
    githubUrl: "https://github.com/melroythomasmathias",
  ),
];
