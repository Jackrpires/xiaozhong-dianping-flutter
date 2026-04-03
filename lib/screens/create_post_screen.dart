import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _shopNameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _addressController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _reasonController = TextEditingController();
  final _tagsController = TextEditingController();
  final List<TextEditingController> _imageControllers = [TextEditingController()];

  @override
  void dispose() {
    _shopNameController.dispose();
    _categoryController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    _reasonController.dispose();
    _tagsController.dispose();
    for (var controller in _imageControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addImageField() {
    setState(() {
      _imageControllers.add(TextEditingController());
    });
  }

  Future<void> _publish() async {
    if (_shopNameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _reasonController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请填写店铺名称、描述和推荐理由')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('发布成功！')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = isDark ? AppColors.dark : AppColors.light;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        backgroundColor: colors.bg,
        elevation: 0,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('取消', style: TextStyle(color: colors.textSecondary)),
        ),
        title: Text(
          AppStrings.createPost,
          style: TextStyle(color: colors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: _publish,
            child: const Text(
              '发布',
              style: TextStyle(
                color: AppColors.accent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('店铺信息', colors),
              _buildInputField(
                controller: _shopNameController,
                hint: '店铺名称',
                colors: colors,
              ),
              const SizedBox(height: 12),
              _buildInputField(
                controller: _categoryController,
                hint: '分类（如：咖啡、烘焙）',
                colors: colors,
              ),
              const SizedBox(height: 12),
              _buildInputField(
                controller: _addressController,
                hint: '地址',
                colors: colors,
              ),
              const SizedBox(height: 24),
              
              _buildSectionTitle('店铺描述', colors),
              _buildTextArea(
                controller: _descriptionController,
                hint: '描述一下这家店的特色...',
                colors: colors,
              ),
              const SizedBox(height: 24),
              
              _buildSectionTitle('推荐理由', colors),
              _buildTextArea(
                controller: _reasonController,
                hint: '为什么推荐这家店？',
                colors: colors,
              ),
              const SizedBox(height: 24),
              
              _buildSectionTitle('标签（用逗号分隔）', colors),
              _buildInputField(
                controller: _tagsController,
                hint: '如：手冲,安静,预约制',
                colors: colors,
              ),
              const SizedBox(height: 24),
              
              _buildSectionTitle('图片链接', colors),
              ..._imageControllers.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildInputField(
                    controller: entry.value,
                    hint: '图片链接 ${entry.key + 1}',
                    colors: colors,
                  ),
                );
              }),
              TextButton.icon(
                onPressed: _addImageField,
                icon: const Icon(Icons.add, color: AppColors.accent),
                label: Text(
                  '添加图片链接',
                  style: TextStyle(color: AppColors.accent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, dynamic colors) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: colors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required dynamic colors,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMedium),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(color: colors.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: colors.textMuted),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildTextArea({
    required TextEditingController controller,
    required String hint,
    required dynamic colors,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMedium),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(color: colors.textPrimary),
        maxLines: 4,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: colors.textMuted),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
}