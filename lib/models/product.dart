/// Класс Product - модель товара в магазине компьютерной техники
/// Содержит всю информацию о товаре: идентификатор, название, категорию,
/// цену, описание, ссылку на изображение, наличие на складе, рейтинг и характеристики
class Product {
  /// Уникальный идентификатор товара (например, '1', '2', '3'...)
  final String id;
  /// Название товара (например, 'Ноутбук ASUS ROG Strix')
  final String name;
  /// Категория товара (Ноутбуки, Мониторы, Периферия, Комплектующие)
  final String category;
  /// Цена товара в рублях (целое число)
  final double price;
  /// Краткое описание товара (отображается на карточке и в деталях)
  final String description;
  /// Ссылка на изображение товара (URL или путь к файлу)
  final String imageUrl;
  /// Наличие товара на складе (true - есть, false - нет)
  final bool inStock;
  /// Рейтинг товара (от 1.0 до 5.0, отображается звёздочками)
  final double rating;
  /// Технические характеристики товара (строка с ключевыми параметрами)
  final String specifications;
  
  /// Конструктор класса Product
  /// Все параметры обязательные (required)
  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.inStock,
    required this.rating,
    required this.specifications,
  });
  
  /// Статический метод: возвращает список товаров для демонстрации
  /// Содержит ноутбуки, мониторы, периферию и комплектующие
  /// (всего 23 товара, часть из них отсутствует на складе)
  static List<Product> getSampleProducts() {
    return [
      // Ноутбуки
      Product(
        id: '1',
        name: 'Ноутбук ASUS ROG Strix',
        category: 'Ноутбуки',
        price: 129990,
        description: 'Игровой ноутбук с процессором Intel Core i9 и видеокартой RTX 4080',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=6d10ef418da63b8988ffb30f28630a58_l-4593053-images-thumbs&n=13',
        inStock: true,
        rating: 4.9,
        specifications: 'Intel Core i9, 32GB RAM, 1TB SSD, RTX 4080, 16" 240Hz',
      ),
      Product(
        id: '2',
        name: 'Ноутбук MacBook Pro 14"',
        category: 'Ноутбуки',
        price: 199990,
        description: 'Профессиональный ноутбук с чипом M3 Pro',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=f797a166e3dd7b0b5e612cdf065c28df_l-3939094-images-thumbs&n=13',
        inStock: true,
        rating: 4.8,
        specifications: 'Apple M3 Pro, 18GB RAM, 512GB SSD, 14" Liquid Retina',
      ),
      Product(
        id: '3',
        name: 'Ноутбук Lenovo ThinkPad',
        category: 'Ноутбуки',
        price: 69990,
        description: 'Бизнес-ноутбук для работы',
        imageUrl: 'https://i.ebayimg.com/images/g/kwcAAOSw-ExoUzWO/s-l1600.jpg',
        inStock: false,
        rating: 4.6,
        specifications: 'Intel Core i7, 16GB RAM, 512GB SSD, 14" FHD',
      ),
      Product(
        id: '10',
        name: 'Ноутбук Dell XPS 15',
        category: 'Ноутбуки',
        price: 159990,
        description: 'Премиальный ноутбук для дизайнеров и разработчиков',
        imageUrl: 'https://i.ebayimg.com/images/g/M~oAAOSwNI9nfs5m/s-l1600.jpg',
        inStock: true,
        rating: 4.7,
        specifications: 'Intel Core i7, 32GB RAM, 1TB SSD, RTX 3050, 15.6" OLED',
      ),
      Product(
        id: '11',
        name: 'Ноутбук HP Victus 16',
        category: 'Ноутбуки',
        price: 74990,
        description: 'Доступный игровой ноутбук',
        imageUrl: 'https://avatars.mds.yandex.net/get-goods_pic/6066226/hate4208fd3ead0015e68e9fafeb26eb9e4/orig',
        inStock: true,
        rating: 4.5,
        specifications: 'AMD Ryzen 5, 16GB RAM, 512GB SSD, RTX 3050, 16.1"',
      ),
      Product(
        id: '12',
        name: 'Ноутбук MSI Stealth 14',
        category: 'Ноутбуки',
        price: 139990,
        description: 'Тонкий игровой ноутбук',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=120dd6264d9abccc2b822b6a94abb138_l-16326063-images-thumbs&n=13',
        inStock: false,
        rating: 4.8,
        specifications: 'Intel Core i7, 16GB RAM, 1TB SSD, RTX 4060, 14"',
      ),
      
      // Мониторы
      Product(
        id: '4',
        name: 'Монитор Samsung Odyssey G7',
        category: 'Мониторы',
        price: 59990,
        description: 'Игровой монитор 32" с изогнутым экраном',
        imageUrl: 'https://i.ebayimg.com/images/g/2n4AAeSwmdhoTQUC/s-l1600.jpg',
        inStock: true,
        rating: 4.7,
        specifications: '32", 4K, 240Hz, 1ms, VA, HDR600',
      ),
      Product(
        id: '5',
        name: 'Монитор LG UltraGear',
        category: 'Мониторы',
        price: 34990,
        description: '27" монитор для игр и работы',
        imageUrl: 'https://www.lg.com/content/dam/channel/wcms/hk_en/images/monitors/gaming/27g810a-b/gallery/ultragear-gaming-27g810a-2025-gallery-gallery-04.jpg/jcr:content/renditions/thum-1600x1062.jpeg?w=800',
        inStock: true,
        rating: 4.5,
        specifications: '27", 2K, 165Hz, 1ms, IPS, G-Sync',
      ),
      Product(
        id: '13',
        name: 'Монитор Dell UltraSharp 27"',
        category: 'Мониторы',
        price: 45990,
        description: 'Профессиональный монитор для дизайнеров',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=c554e004334a383033e054efdc8afaf3_l-4413591-images-thumbs&n=13',
        inStock: true,
        rating: 4.9,
        specifications: '27", 4K, 60Hz, IPS, USB-C, 100% sRGB',
      ),
      Product(
        id: '14',
        name: 'Монитор AOC 24G2SPU',
        category: 'Мониторы',
        price: 18990,
        description: 'Бюджетный игровой монитор',
        imageUrl: 'https://avatars.mds.yandex.net/get-mpic/1861069/img_id3358392780400284405.jpeg/orig',
        inStock: true,
        rating: 4.6,
        specifications: '24", Full HD, 165Hz, 1ms, IPS',
      ),
      Product(
        id: '15',
        name: 'Монитор BenQ PD3220U',
        category: 'Мониторы',
        price: 119990,
        description: 'Профессиональный 4K монитор для видео-монтажа',
        imageUrl: 'https://basket-10.wbbasket.ru/vol1341/part134122/134122126/images/big/1.webp',
        inStock: false,
        rating: 4.8,
        specifications: '32", 4K, 60Hz, IPS, HDR10, Thunderbolt 3',
      ),

      // Периферия
      Product(
        id: '6',
        name: 'Клавиатура Logitech G Pro',
        category: 'Периферия',
        price: 14990,
        description: 'Механическая клавиатура для киберспорта',
        imageUrl: 'https://avatars.mds.yandex.net/get-mpic/4509881/2a00000194f799d5df8cc381d6d573b685b3/orig',
        inStock: true,
        rating: 4.8,
        specifications: 'Mechanical, GX Blue, RGB, Detachable USB-C',
      ),
      Product(
        id: '7',
        name: 'Мышь Razer DeathAdder V3',
        category: 'Периферия',
        price: 9990,
        description: 'Легкая игровая мышь',
        imageUrl: 'https://cdn1.technopark.ru/technopark/photos_resized/product/1000_1000/809152/2_809152.jpg?timestamp=2025-11-10_16-41-19',
        inStock: true,
        rating: 4.9,
        specifications: '30K DPI, 59g, Optical Switches, RGB',
      ),
      Product(
        id: '16',
        name: 'Наушники HyperX Cloud II',
        category: 'Периферия',
        price: 8990,
        description: 'Игровые наушники с шумоподавлением',
        imageUrl: 'https://ir.ozone.ru/s3/multimedia-m/6597157774.jpg',
        inStock: true,
        rating: 4.7,
        specifications: '7.1 Virtual Surround, USB, 3.5mm, Noise-cancelling mic',
      ),
      Product(
        id: '17',
        name: 'Коврик для мыши SteelSeries QcK',
        category: 'Периферия',
        price: 2990,
        description: 'Профессиональный игровой коврик',
        imageUrl: 'https://ir.ozone.ru/s3/multimedia-1/6739544665.jpg',
        inStock: true,
        rating: 4.8,
        specifications: '450x400mm, 2mm thickness, Cloth surface',
      ),
      Product(
        id: '18',
        name: 'Веб-камера Logitech C920',
        category: 'Периферия',
        price: 6990,
        description: 'Full HD веб-камера для стримов и конференций',
        imageUrl: 'https://cdn1.ozone.ru/s3/multimedia-4/c600/6352105960.jpg',
        inStock: true,
        rating: 4.6,
        specifications: '1080p, 30fps, Dual microphones, Autofocus',
      ),

      // Комплектующие
      Product(
        id: '8',
        name: 'SSD Samsung 980 Pro 2TB',
        category: 'Комплектующие',
        price: 25990,
        description: 'NVMe SSD для максимальной производительности',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=84cb5b1a89cad8d8492e07af939845b5_l-10639895-images-thumbs&n=13',
        inStock: true,
        rating: 4.9,
        specifications: '2TB, NVMe PCIe 4.0, 7000MB/s Read, 5100MB/s Write',
      ),
      Product(
        id: '9',
        name: 'RAM Kingston Fury 32GB',
        category: 'Комплектующие',
        price: 18990,
        description: 'DDR5 оперативная память',
        imageUrl: 'https://avatars.mds.yandex.net/get-mpic/15544503/k_plus_sd7OiZwa6l8crvQcs9id/orig',
        inStock: false,
        rating: 4.7,
        specifications: '32GB (2x16GB), DDR5, 6000MHz, RGB',
      ),
      Product(
        id: '19',
        name: 'MSI Видеокарта GeForce RTX 4070 Ti',
        category: 'Комплектующие',
        price: 89990,
        description: 'Мощная видеокарта для игр в 4K',
        imageUrl: 'https://ir.ozone.ru/s3/multimedia-k/wc2500/6833606636.jpg?timestamp=639065810166961887',
        inStock: true,
        rating: 4.9,
        specifications: '12GB GDDR6X, 7680 CUDA Cores, 4K Gaming',
      ),
      Product(
        id: '20',
        name: 'Процессор Intel Core i9-14900K',
        category: 'Комплектующие',
        price: 69990,
        description: 'Флагманский процессор для игр и работы',
        imageUrl: 'https://i.ebayimg.com/images/g/2SkAAOSw1pdnSqFy/s-l1600.jpg',
        inStock: true,
        rating: 4.8,
        specifications: '24 cores, 32 threads, 6.0GHz Max Turbo, 36MB Cache',
      ),
      Product(
        id: '21',
        name: 'Материнская плата ASUS ROG Maximus',
        category: 'Комплектующие',
        price: 45990,
        description: 'Топовая материнская плата для игр',
        imageUrl: 'https://avatars.mds.yandex.net/get-goods_pic/14867944/hat76096735a708b667d91ec2159f374d78/orig',
        inStock: true,
        rating: 4.8,
        specifications: 'Z790 Chipset, DDR5, PCIe 5.0, WiFi 7',
      ),
      Product(
        id: '22',
        name: 'Блок питания Corsair RM1000e',
        category: 'Комплектующие',
        price: 18990,
        description: 'Мощный блок питания для высокопроизводительных систем',
        imageUrl: 'https://avatars.mds.yandex.net/get-mpic/3912211/img_id205268658567281120.jpeg/orig',
        inStock: true,
        rating: 4.7,
        specifications: '1000W, 80+ Gold, Fully Modular, ATX 3.0',
      ),
      Product(
        id: '23',
        name: 'Кулер Noctua NH-D15',
        category: 'Комплектующие',
        price: 10990,
        description: 'Лучший воздушный кулер для процессора',
        imageUrl: 'https://avatars.mds.yandex.net/get-goods_pic/15114682/hat4c876ac24a8a8627d8c3525fe96884cd/orig',
        inStock: true,
        rating: 4.9,
        specifications: 'Dual fans, 1500 RPM, Low noise, 250W TDP',
      ),
    ];
  }
}