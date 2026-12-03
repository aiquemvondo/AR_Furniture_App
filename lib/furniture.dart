class Furniture {
  final String name;
  final double price;
  final String modelPath;
  final String? iosPath;

  const Furniture({
    required this.name,
    required this.price,
    required this.modelPath,
    this.iosPath,
  });
}

const catalog = [
  Furniture(name: 'Armchair', price: 249, modelPath: 'models/arm_chair.glb'),
  Furniture(name: 'Bed',      price: 599, modelPath: 'models/bed.glb'),
  Furniture(name: 'Desk',     price: 329, modelPath: 'models/desk.glb'),
  Furniture(name: 'Lamp',     price: 89,  modelPath: 'models/lamp.glb'),
  Furniture(name: 'Sofa',     price: 799, modelPath: 'models/sofa.glb'),
];
