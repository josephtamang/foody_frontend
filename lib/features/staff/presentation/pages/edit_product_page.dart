import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../../menu/presentation/bloc/product_provider.dart';
import '../../../category/presentation/bloc/category_provider.dart';
import '../../../menu/domain/entities/product.dart';
import '../../../../core/utils/constants.dart';

class EditProductPage extends StatefulWidget {
  final Product product;
  
  const EditProductPage({Key? key, required this.product}) : super(key: key);

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Basic Info
  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _priceController;
  String? _selectedCategoryId;
  bool _isVeg = false;
  Uint8List? _imageBytes;
  String? _fileName;
  
  // Promotional Flags
  bool _isFeatured = false;
  bool _isHotDeal = false;
  bool _isDailySpecial = false;
  bool _isChefSpecial = false;
  
  // Discount & Offers
  String _discountType = 'none';
  late TextEditingController _discountValueController;
  late TextEditingController _offerLabelController;
  DateTime? _offerValidUntil;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    
    // Initialize with existing product data
    _nameController = TextEditingController(text: widget.product.name);
    _descController = TextEditingController(text: widget.product.description);
    _priceController = TextEditingController(text: widget.product.price.toString());
    _selectedCategoryId = widget.product.categoryId;
    _isVeg = widget.product.isVeg;
    
    _isFeatured = widget.product.isFeatured;
    _isHotDeal = widget.product.isHotDeal;
    _isDailySpecial = widget.product.isDailySpecial;
    _isChefSpecial = widget.product.isChefSpecial;
    
    _discountType = widget.product.discountType;
    _discountValueController = TextEditingController(text: widget.product.discountValue.toString());
    _offerLabelController = TextEditingController(text: widget.product.offerLabel);
    _offerValidUntil = widget.product.offerValidUntil;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _discountValueController.dispose();
    _offerLabelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Edit Product'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Basic Info'),
            Tab(text: 'Promotional'),
            Tab(text: 'Discounts'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBasicInfoTab(),
          _buildPromotionalTab(),
          _buildDiscountsTab(),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Color(0xFF7B3F3F)),
                ),
                child: const Text('Cancel'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _updateProduct,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: const Color(0xFF7B3F3F),
                ),
                child: const Text('Update Product'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Consumer<CategoryProvider>(
        builder: (context, categoryProvider, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Product Name *',
                  hintText: 'e.g., Margherita Pizza',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Describe your product...',
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Price (Rs) *',
                  hintText: '0.00',
                  prefixText: 'Rs ',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategoryId,
                decoration: const InputDecoration(
                  labelText: 'Category *',
                ),
                items: categoryProvider.categories
                    .map((cat) => DropdownMenuItem(
                          value: cat.id,
                          child: Text(cat.name),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _selectedCategoryId = value),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Vegetarian'),
                subtitle: const Text('Mark this product as vegetarian'),
                value: _isVeg,
                onChanged: (value) => setState(() => _isVeg = value),
                activeThumbColor: const Color(0xFF7B3F3F),
                contentPadding: EdgeInsets.zero,
              ),
              const Divider(),
              const SizedBox(height: 8),
              const Text(
                'Product Image',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (_imageBytes != null)
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: MemoryImage(_imageBytes!),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else if (widget.product.image.isNotEmpty)
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage('${AppConstants.imageBaseUrl}${widget.product.image}'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.image),
                label: Text(_fileName ?? 'Change Image'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  foregroundColor: const Color(0xFF7B3F3F),
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPromotionalTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Promotional Flags',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Mark this product with special badges to attract customers',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildPromotionalCard(
            'Featured',
            'Highlight this item on the menu',
            Icons.star,
            Colors.amber,
            _isFeatured,
            (value) => setState(() => _isFeatured = value),
          ),
          const SizedBox(height: 12),
          _buildPromotionalCard(
            'Hot Deal',
            'Limited time offer badge',
            Icons.local_fire_department,
            Colors.red,
            _isHotDeal,
            (value) => setState(() => _isHotDeal = value),
          ),
          const SizedBox(height: 12),
          _buildPromotionalCard(
            'Daily Special',
            'Today\'s special recommendation',
            Icons.today,
            Colors.blue,
            _isDailySpecial,
            (value) => setState(() => _isDailySpecial = value),
          ),
          const SizedBox(height: 12),
          _buildPromotionalCard(
            'Chef Special',
            'Chef\'s personal recommendation',
            Icons.restaurant_menu,
            Colors.purple,
            _isChefSpecial,
            (value) => setState(() => _isChefSpecial = value),
          ),
        ],
      ),
    );
  }

  Widget _buildPromotionalCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value ? color : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: SwitchListTile(
        title: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
        activeThumbColor: color,
      ),
    );
  }

  Widget _buildDiscountsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Discount & Offers',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          const Text('Discount Type', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _discountType,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'none', child: Text('No Discount')),
              DropdownMenuItem(value: 'percentage', child: Text('Percentage Off')),
              DropdownMenuItem(value: 'fixed', child: Text('Fixed Amount Off')),
            ],
            onChanged: (value) => setState(() => _discountType = value ?? 'none'),
          ),
          if (_discountType != 'none') ...[
            const SizedBox(height: 16),
            TextField(
              controller: _discountValueController,
              decoration: InputDecoration(
                labelText: _discountType == 'percentage' ? 'Discount Percentage' : 'Discount Amount (Rs)',
                hintText: _discountType == 'percentage' ? 'e.g., 20' : 'e.g., 100',
                suffixText: _discountType == 'percentage' ? '%' : 'Rs',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _offerLabelController,
              decoration: const InputDecoration(
                labelText: 'Offer Label (Optional)',
                hintText: 'e.g., 50% Off, Buy 2 Get 1',
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Valid Until (Optional)'),
              subtitle: Text(
                _offerValidUntil != null
                    ? '${_offerValidUntil!.day}/${_offerValidUntil!.month}/${_offerValidUntil!.year}'
                    : 'No expiry date',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _offerValidUntil ?? DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) {
                  setState(() => _offerValidUntil = date);
                }
              },
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _imageBytes = bytes;
        _fileName = image.name;
      });
    }
  }

  Future<void> _updateProduct() async {
    if (_nameController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    try {
      await context.read<ProductProvider>().updateProduct(
            id: widget.product.id,
            name: _nameController.text,
            description: _descController.text,
            price: double.parse(_priceController.text),
            categoryId: _selectedCategoryId,
            isVeg: _isVeg,
            isFeatured: _isFeatured,
            isHotDeal: _isHotDeal,
            isDailySpecial: _isDailySpecial,
            isChefSpecial: _isChefSpecial,
            discountType: _discountType,
            discountValue: _discountType != 'none' ? double.tryParse(_discountValueController.text) : null,
            offerLabel: _offerLabelController.text.isNotEmpty ? _offerLabelController.text : null,
            offerValidUntil: _offerValidUntil,
            imageBytes: _imageBytes,
            fileName: _fileName,
          );
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product updated successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }
}

