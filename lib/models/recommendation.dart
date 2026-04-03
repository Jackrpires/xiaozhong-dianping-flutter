import 'shop.dart';

class Recommendation {
  final String id;
  final Curator curator;
  final Shop shop;
  final List<String> images;
  final Coordinates coordinates;
  final String reason;
  final String date;

  Recommendation({
    required this.id,
    required this.curator,
    required this.shop,
    required this.images,
    required this.coordinates,
    required this.reason,
    required this.date,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      id: json['id'] as String,
      curator: Curator.fromJson(json['curator'] as Map<String, dynamic>),
      shop: Shop.fromJson(json['shop'] as Map<String, dynamic>),
      images: List<String>.from(json['images'] as List),
      coordinates: Coordinates.fromJson(json['coordinates'] as Map<String, dynamic>),
      reason: json['reason'] as String,
      date: json['date'] as String,
    );
  }

  // 10个演示数据
  static List<Recommendation> get mockRecommendations => [
    Recommendation(
      id: '1',
      curator: Curator(
        name: '咖啡猎人小陈',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=chen',
        bio: '专注手冲咖啡5年',
      ),
      shop: Shop(
        name: 'Hidden Brew Lab',
        category: '精品咖啡',
        address: '静安区愚园路1088弄',
        description: '藏在弄堂里的宝藏店，没有上任何平台，是我喝过最用心的手冲。',
        tags: ['手冲', '瑰夏', '安静'],
      ),
      images: ['https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800'],
      coordinates: Coordinates(lat: 31.225, lng: 121.445),
      reason: '这家没有上任何平台，是我喝过最用心的手冲。',
      date: '2026-03-28',
    ),
    Recommendation(
      id: '2',
      curator: Curator(
        name: '面包控阿雅',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=aya',
        bio: '寻找城市里的好面包',
      ),
      shop: Shop(
        name: '月夜面包房',
        category: '烘焙',
        address: '徐汇区安福路255号',
        description: '只在深夜营业的神秘面包房，凌晨2点新鲜出炉。',
        tags: ['可颂', '法棍', '深夜'],
      ),
      images: ['https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800'],
      coordinates: Coordinates(lat: 31.215, lng: 121.455),
      reason: '凌晨2点新鲜出炉的面包，香味能飘半条街。',
      date: '2026-03-25',
    ),
    Recommendation(
      id: '3',
      curator: Curator(
        name: '书店漫步者',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=book',
        bio: '在书页间旅行',
      ),
      shop: Shop(
        name: '半日闲书店',
        category: '书店',
        address: '黄浦区绍兴路19号',
        description: '可以躺着看书的老洋房书店，还有老板亲手泡的茶。',
        tags: ['独立书店', '老洋房', '茶'],
      ),
      images: ['https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800'],
      coordinates: Coordinates(lat: 31.210, lng: 121.480),
      reason: '在这家书店里，时间仿佛变慢了。',
      date: '2026-03-20',
    ),
    Recommendation(
      id: '4',
      curator: Curator(
        name: '清酒爱好者',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=sake',
        bio: '探索清酒的世界',
      ),
      shop: Shop(
        name: '琥珀酒场',
        category: '日式酒馆',
        address: '长宁区古北路555号',
        description: '需要熟人介绍才能进的清酒专门店，有超过100种清酒。',
        tags: ['清酒', '居酒屋', '预约制'],
      ),
      images: ['https://images.unsplash.com/photo-1516594915697-87eb3b1c14ea?w=800'],
      coordinates: Coordinates(lat: 31.200, lng: 121.400),
      reason: '店主是清酒唎酒师，每次推荐都很准。',
      date: '2026-03-15',
    ),
    Recommendation(
      id: '5',
      curator: Curator(
        name: '复古收藏家',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=vintage',
        bio: '寻找 vintage 宝藏',
      ),
      shop: Shop(
        name: '时光杂货铺',
        category: '杂货',
        address: '普陀区M50创意园',
        description: '卖80-90年代老物件的店，每件都有故事。',
        tags: ['复古', 'vintage', '老物件'],
      ),
      images: ['https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800'],
      coordinates: Coordinates(lat: 31.240, lng: 121.430),
      reason: '在这里找到了小时候用的同款铅笔盒。',
      date: '2026-03-10',
    ),
    Recommendation(
      id: '6',
      curator: Curator(
        name: '拉面侦探',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ramen',
        bio: '一碗拉面的朝圣',
      ),
      shop: Shop(
        name: '麺屋一燈',
        category: '拉面',
        address: '静安区南京西路1025号',
        description: '每天只卖30碗的拉面店，汤头熬8小时。',
        tags: ['拉面', '豚骨', '限量'],
      ),
      images: ['https://images.unsplash.com/photo-1557872943-16a5ac26437e?w=800'],
      coordinates: Coordinates(lat: 31.230, lng: 121.450),
      reason: '汤头浓郁到挂唇，面劲道有嚼劲。',
      date: '2026-03-05',
    ),
    Recommendation(
      id: '7',
      curator: Curator(
        name: '植物疗愈师',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=plant',
        bio: '在植物中找到平静',
      ),
      shop: Shop(
        name: '森呼吸花房',
        category: '花店',
        address: '徐汇区武康路198号',
        description: '可以喝咖啡的植物工作室，满屋都是绿植。',
        tags: ['植物', '咖啡', '工作坊'],
      ),
      images: ['https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=800'],
      coordinates: Coordinates(lat: 31.215, lng: 121.445),
      reason: '被绿植包围的感觉太治愈了。',
      date: '2026-02-28',
    ),
    Recommendation(
      id: '8',
      curator: Curator(
        name: '黑胶骑士',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=vinyl',
        bio: '唱片机上的时光',
      ),
      shop: Shop(
        name: '旋转唱片行',
        category: '唱片',
        address: '黄浦区巨鹿路675号',
        description: '可以试听的黑胶唱片店，爵士乐收藏很全。',
        tags: ['黑胶', '爵士', '试听'],
      ),
      images: ['https://images.unsplash.com/photo-1603048588665-791ca8aea617?w=800'],
      coordinates: Coordinates(lat: 31.220, lng: 121.465),
      reason: '在这里淘到了绝版爵士唱片。',
      date: '2026-02-20',
    ),
    Recommendation(
      id: '9',
      curator: Curator(
        name: '茶事匠人',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=tea',
        bio: '一杯茶的修行',
      ),
      shop: Shop(
        name: '听雨茶寮',
        category: '茶馆',
        address: '青浦区朱家角古镇',
        description: '临河的老茶馆，雨天来这里最舒服。',
        tags: ['茶', '古镇', '河景'],
      ),
      images: ['https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=800'],
      coordinates: Coordinates(lat: 31.110, lng: 121.050),
      reason: '雨天听着雨声喝茶，人生最惬意的时刻。',
      date: '2026-02-15',
    ),
    Recommendation(
      id: '10',
      curator: Curator(
        name: '手作达人',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=craft',
        bio: '用双手创造美好',
      ),
      shop: Shop(
        name: '慢时光工坊',
        category: '手作',
        address: '杨浦区大学路302号',
        description: '可以学陶艺和皮具的工作室，做完可以直接带走。',
        tags: ['陶艺', '皮具', 'DIY'],
      ),
      images: ['https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800'],
      coordinates: Coordinates(lat: 31.305, lng: 121.515),
      reason: '做完一个陶杯，感觉时间都变慢了。',
      date: '2026-02-10',
    ),
  ];
}