import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../announcement/presentation/bloc/announcement_provider.dart';
import '../../../announcement/domain/entities/announcement.dart';

class StaffAnnouncementsPage extends StatefulWidget {
  const StaffAnnouncementsPage({Key? key}) : super(key: key);

  @override
  State<StaffAnnouncementsPage> createState() => _StaffAnnouncementsPageState();
}

class _StaffAnnouncementsPageState extends State<StaffAnnouncementsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AnnouncementProvider>().loadAllAnnouncements();
    });
  }

  void _showCreateDialog() {
    showDialog(
      context: context,
      builder: (context) => const AnnouncementDialog(),
    ).then((result) {
      if (result != null) {
        final provider = context.read<AnnouncementProvider>();
        provider.createAnnouncement(
          title: result['title'],
          body: result['body'],
          type: result['type'],
          isPinned: result['isPinned'],
          isActive: result['isActive'],
          expiresAt: result['expiresAt'],
          onSuccess: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Announcement created successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          },
          onError: (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: $error'),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      }
    });
  }

  void _showEditDialog(Announcement announcement) {
    showDialog(
      context: context,
      builder: (context) => AnnouncementDialog(announcement: announcement),
    ).then((result) {
      if (result != null) {
        final provider = context.read<AnnouncementProvider>();
        provider.updateAnnouncement(
          id: announcement.id,
          title: result['title'],
          body: result['body'],
          type: result['type'],
          isPinned: result['isPinned'],
          isActive: result['isActive'],
          expiresAt: result['expiresAt'],
          onSuccess: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Announcement updated successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          },
          onError: (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: $error'),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      }
    });
  }

  void _deleteAnnouncement(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Announcement'),
        content: const Text('Are you sure you want to delete this announcement?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              final provider = context.read<AnnouncementProvider>();
              provider.deleteAnnouncement(
                id: id,
                onSuccess: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Announcement deleted'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                onError: (error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error: $error'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Announcements'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<AnnouncementProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.announcements.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null && provider.announcements.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${provider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadAllAnnouncements(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.loadAllAnnouncements(),
            child: Column(
              children: [
                // Stats Cards
                _buildStatsCards(provider),
                // Announcements List
                Expanded(
                  child: provider.announcements.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: provider.announcements.length,
                          itemBuilder: (context, index) {
                            return _buildAnnouncementCard(
                              provider.announcements[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateDialog,
        backgroundColor: const Color(0xFF7B3F3F),
        icon: const Icon(Icons.add),
        label: const Text('New'),
      ),
    );
  }

  Widget _buildStatsCards(AnnouncementProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildStatCard(
            'Total',
            provider.totalCount.toString(),
            Colors.grey,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            'Active (this page)',
            provider.activeCount.toString(),
            Colors.green,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            'Pinned (this page)',
            provider.pinnedCount.toString(),
            const Color(0xFF7B3F3F),
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            'Hidden (this page)',
            provider.hiddenCount.toString(),
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.campaign_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'No announcements yet',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first announcement',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(Announcement announcement) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: announcement.isPinned
            ? Border.all(color: const Color(0xFF7B3F3F), width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _getTypeColor(announcement.type).withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _getTypeIcon(announcement.type),
                  color: _getTypeColor(announcement.type),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    announcement.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D2A5A),
                    ),
                  ),
                ),
                if (announcement.isPinned)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7B3F3F),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.push_pin, size: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          'Pinned',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  announcement.body,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildChip(
                      _getTypeLabel(announcement.type),
                      _getTypeColor(announcement.type),
                    ),
                    _buildChip(
                      announcement.isActive ? 'Active' : 'Inactive',
                      announcement.isActive ? Colors.green : Colors.grey,
                    ),
                    if (announcement.expiresAt != null)
                      _buildChip(
                        announcement.isExpired
                            ? 'Expired'
                            : 'Expires ${DateFormat('MMM dd').format(announcement.expiresAt!)}',
                        announcement.isExpired ? Colors.red : Colors.orange,
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Created ${DateFormat('MMM dd, yyyy • hh:mm a').format(announcement.createdAt)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          // Actions
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                // View Icon
                IconButton(
                  onPressed: () {
                    // Toggle visibility
                    final provider = context.read<AnnouncementProvider>();
                    provider.updateAnnouncement(
                      id: announcement.id,
                      title: announcement.title,
                      body: announcement.body,
                      type: announcement.type,
                      isPinned: announcement.isPinned,
                      isActive: !announcement.isActive, // Toggle active state
                      expiresAt: announcement.expiresAt,
                      onSuccess: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(announcement.isActive 
                                ? 'Announcement hidden' 
                                : 'Announcement shown'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      onError: (error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: $error'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                    );
                  },
                  icon: Icon(
                    announcement.isActive 
                        ? Icons.visibility 
                        : Icons.visibility_off,
                    size: 20,
                  ),
                  tooltip: announcement.isActive ? 'Hide' : 'Show',
                  color: announcement.isActive 
                      ? Colors.grey.shade600 
                      : Colors.red,
                ),
                const Spacer(),
                // Edit Button
                TextButton.icon(
                  onPressed: () => _showEditDialog(announcement),
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text('Edit'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF7B3F3F),
                  ),
                ),
                const SizedBox(width: 8),
                // Delete Button
                TextButton.icon(
                  onPressed: () => _deleteAnnouncement(announcement.id),
                  icon: const Icon(Icons.delete, size: 18),
                  label: const Text('Delete'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'offer':
        return Colors.green;
      case 'event':
        return Colors.blue;
      case 'notice':
        return Colors.orange;
      case 'closure':
        return Colors.red;
      case 'update':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'offer':
        return Icons.local_offer;
      case 'event':
        return Icons.event;
      case 'notice':
        return Icons.info;
      case 'closure':
        return Icons.cancel;
      case 'update':
        return Icons.update;
      default:
        return Icons.campaign;
    }
  }

  String _getTypeLabel(String type) {
    return type[0].toUpperCase() + type.substring(1);
  }
}

// Announcement Dialog for Create/Edit
class AnnouncementDialog extends StatefulWidget {
  final Announcement? announcement;

  const AnnouncementDialog({Key? key, this.announcement}) : super(key: key);

  @override
  State<AnnouncementDialog> createState() => _AnnouncementDialogState();
}

class _AnnouncementDialogState extends State<AnnouncementDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  late String _selectedType;
  late bool _isActive;
  late bool _isPinned;
  DateTime? _expiresAt;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.announcement?.title ?? '',
    );
    _bodyController = TextEditingController(
      text: widget.announcement?.body ?? '',
    );
    _selectedType = widget.announcement?.type ?? 'notice';
    _isActive = widget.announcement?.isActive ?? true;
    _isPinned = widget.announcement?.isPinned ?? false;
    _expiresAt = widget.announcement?.expiresAt;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final result = {
      'title': _titleController.text.trim(),
      'body': _bodyController.text.trim(),
      'type': _selectedType,
      'isPinned': _isPinned,
      'isActive': _isActive,
      'expiresAt': _expiresAt,
    };

    Navigator.pop(context, result);
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _expiresAt ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _expiresAt = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color(0xFF7B3F3F);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 700),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: primaryBrown,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.campaign, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.announcement == null
                          ? 'New Announcement'
                          : 'Edit Announcement',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),
            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Title
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          labelText: 'Title *',
                          hintText: 'e.g. Happy Hour Today! 50% Off All Drinks',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          counterText: '${_titleController.text.length}/100',
                        ),
                        maxLength: 100,
                        validator: (v) =>
                            v != null && v.trim().isNotEmpty
                                ? null
                                : 'Title is required',
                        onChanged: (v) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      // Message
                      TextFormField(
                        controller: _bodyController,
                        decoration: InputDecoration(
                          labelText: 'Message *',
                          hintText: 'Describe the announcement in detail...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          counterText: '${_bodyController.text.length}/1000',
                          alignLabelWithHint: true,
                        ),
                        maxLength: 1000,
                        maxLines: 5,
                        validator: (v) =>
                            v != null && v.trim().isNotEmpty
                                ? null
                                : 'Message is required',
                        onChanged: (v) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      // Type
                      DropdownButtonFormField<String>(
                        initialValue: _selectedType,
                        decoration: InputDecoration(
                          labelText: 'Type',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'notice', child: Text('Notice')),
                          DropdownMenuItem(value: 'offer', child: Text('Offer')),
                          DropdownMenuItem(value: 'event', child: Text('Event')),
                          DropdownMenuItem(value: 'closure', child: Text('Closure')),
                          DropdownMenuItem(value: 'update', child: Text('Update')),
                        ],
                        onChanged: (v) => setState(() => _selectedType = v!),
                      ),
                      const SizedBox(height: 16),
                      // Expires At
                      InkWell(
                        onTap: _selectDate,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Expires At',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            suffixIcon: _expiresAt != null
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () => setState(() => _expiresAt = null),
                                  )
                                : const Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            _expiresAt != null
                                ? DateFormat('MMM dd, yyyy • hh:mm a').format(_expiresAt!)
                                : 'No expiration',
                            style: TextStyle(
                              color: _expiresAt != null ? Colors.black87 : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Toggles
                      Row(
                        children: [
                          Expanded(
                            child: SwitchListTile(
                              title: const Text('Active'),
                              subtitle: const Text('Visible to customers'),
                              value: _isActive,
                              onChanged: (v) => setState(() => _isActive = v),
                              activeThumbColor: primaryBrown,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: SwitchListTile(
                              title: const Text('Pinned'),
                              subtitle: const Text('Show at top'),
                              value: _isPinned,
                              onChanged: (v) => setState(() => _isPinned = v),
                              activeThumbColor: primaryBrown,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Actions
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBrown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      widget.announcement == null
                          ? 'Create Announcement'
                          : 'Save Changes',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

