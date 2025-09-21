import 'package:fitness_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CardsPage extends StatefulWidget {
  @override
  _CardsPageState createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> with TickerProviderStateMixin {
  TabController? _tabController;
  AnimationController? _animationController;
  Animation<double>? _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: Duration(milliseconds: 350),
    );

    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController!,
      curve: Curves.easeInOut,
    ));

    _animationController!.forward();
  }

  @override
  void dispose() {
    _tabController?.dispose();
    _animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation!,
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: BouncingScrollPhysics(),
                  children: [
                    _buildFitCardsTab(),
                    _buildGymCardsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// HEADER
  Widget _buildHeader() {
    return Container(
      // padding: const EdgeInsets.all(8.0),
     
    
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios_new,
                color: Colors.black87, size: 20),
          ),
          SizedBox(width: 16),
          Text(
            'Cards',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  /// TAB BAR
  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      height: 50,
     
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Colors.lime[400],
          borderRadius: BorderRadius.circular(25),
        ),
        indicatorColor: Colors.transparent,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey[700],
        labelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 15,
          letterSpacing: 1.2,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 15,
          letterSpacing: 0.2,
        ),
        splashFactory: NoSplash.splashFactory,
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        tabs: [
          Tab(text: 'Fit cards'),
          Tab(text: 'Gym cards'),
        ],
      ),
    );
  }

  /// FIT CARDS TAB
  Widget _buildFitCardsTab() {
    final fitCards = [
      {
        'name': 'Super Fit Card',
        'coins': '2000 coins',
        'gradient': LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.flash_on,
      },
      {
        'name': 'Pro Fit Card',
        'coins': '6000 coins',
        'gradient': LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.emoji_events,
      },
      {
        'name': 'Premium Fit Card',
        'coins': '10,000 coins',
        'gradient': LinearGradient(
          colors: [Color(0xFF7B1FA2), Color(0xFF9C27B0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        'icon': Icons.star,
      },
    ];

    return ListView.builder(
      padding: EdgeInsets.all(20),
      physics: BouncingScrollPhysics(),
      itemCount: fitCards.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            // Navigate to card details page
            Get.toNamed(AppRoutes.cardDetails);
          },
          child: _buildFitCard(fitCards[index]));
      },
    );
  }

  Widget _buildFitCard(Map<String, dynamic> card) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card['name'],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.monetization_on,
                        size: 16, color: Colors.orange[600]),
                    SizedBox(width: 10),
                    Text(
                      card['coins'],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 140,
            height: 90,
            decoration: BoxDecoration(
              gradient: card['gradient'] as LinearGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: _buildCardDesign(card),
          ),
        ],
      ),
    );
  }

  Widget _buildCardDesign(Map<String, dynamic> card) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FIT CARD',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                card['icon'] as IconData,
                color: Colors.white,
                size: 20,
              ),
              Text(
                'PREMIUM',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// GYM CARDS TAB
  Widget _buildGymCardsTab() {
    final gyms = [
      {
        'name': 'Atnex',
        'location': 'Kothrud, Pune',
        'rating': 4.5,
        'services': ['Pilates', 'Cardio', 'Strength Training'],
        'extraServices': '+3',
        'image':
            'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=300&q=80',
      },
      {
        'name': 'Cult Fit',
        'location': 'Baner, Pune',
        'rating': 4.2,
        'services': ['Strength Training', 'Cardio', 'Yoga'],
        'extraServices': '+4',
        'image':
            'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=300&q=80',
      },
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search gym centers, trainers, etc...',
                hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12),
                  child: Icon(Icons.search,
                      color: Colors.grey[400], size: 22),
                ),
                suffixIcon: Icon(Icons.tune, color: Colors.lime[600], size: 20),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20),
            physics: BouncingScrollPhysics(),
            itemCount: gyms.length,
            itemBuilder: (context, index) {
              return _buildGymCard(gyms[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGymCard(Map<String, dynamic> gym) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gym['name'],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[500]),
                    SizedBox(width: 4),
                    Text(
                      gym['location'],
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    ...List.generate(5, (index) {
                      double rating = gym['rating'];
                      if (index < rating.floor()) {
                        return Icon(Icons.star,
                            size: 16, color: Colors.amber[600]);
                      } else if (index < rating) {
                        return Icon(Icons.star_half,
                            size: 16, color: Colors.amber[600]);
                      } else {
                        return Icon(Icons.star_border,
                            size: 16, color: Colors.grey[300]);
                      }
                    }),
                    SizedBox(width: 6),
                    Text(
                      gym['rating'].toString(),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: DecorationImage(
                image: NetworkImage(gym['image']),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
