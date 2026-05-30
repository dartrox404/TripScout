class Imagedata {
  final String image, date, europeaname, name;

  Imagedata({
    required this.image,
    required this.date,
    required this.europeaname,
    required this.name,
  });
}

List<Imagedata> imagelist = [
  Imagedata(
    image: 'assets/images/1.webp',
    date: "Apr 15 - Apr 20",
    name: "Tulip Fields Fever",
    europeaname: "Lisse (Keukenhof)",
  ),
  Imagedata(
    image: 'assets/images/2.webp',
    date: "May 01 - May 06",
    name: "Romantic Paris Tour",
    europeaname: "Paris (France)",
  ),
  Imagedata(
    image: 'assets/images/3.webp',
    date: "Jun 10 - Jun 15",
    name: "Historic Rome Escape",
    europeaname: "Rome (Italy)",
  ),
  Imagedata(
    image: 'assets/images/4.webp',
    date: "Jul 05 - Jul 12",
    name: "Sunny Spain Journey",
    europeaname: "Barcelona (Spain)",
  ),
  Imagedata(
    image: 'assets/images/5.webp',
    date: "Aug 18 - Aug 24",
    name: "Canal City Adventure",
    europeaname: "Amsterdam (NL)",
  ),
  Imagedata(
    image: 'assets/images/6.webp',
    date: "Sep 03 - Sep 08",
    name: "Royal Vienna Nights",
    europeaname: "Vienna (Austria)",
  ),
  Imagedata(
    image: 'assets/images/7.webp',
    date: "Oct 11 - Oct 16",
    name: "Autumn in Prague",
    europeaname: "Prague (Czech Republic)",
  ),
  Imagedata(
    image: 'assets/images/8.webp',
    date: "Nov 20 - Nov 25",
    name: "Swiss Alps Experience",
    europeaname: "Zurich (Switzerland)",
  ),
];
