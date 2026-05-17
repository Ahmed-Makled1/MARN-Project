import 'dart:io';
import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/date_formatter.dart';
import 'package:MARN/features/booking_contracts_payments/domain/entities/contract_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/features/booking_contracts_payments/presentation/state_management/cubit/booking_contract_cubit.dart';
import 'package:file_picker/file_picker.dart' as fp;

class ContractViewWidget extends StatefulWidget {
  final ContractDetailsEntity contract;

  const ContractViewWidget({super.key, required this.contract});

  @override
  State<ContractViewWidget> createState() => _ContractViewWidgetState();
}

class _ContractViewWidgetState extends State<ContractViewWidget> {
  File? _selectedFile;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Download, sign, and upload your rental agreement',
          style: AppTextStyles.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        _buildContractStatus(),
        const SizedBox(height: 16),
        _buildContractDetails(context),
        const SizedBox(height: 16),
        _buildDownloadPdfContract(context),
        const SizedBox(height: 16),
        _buildDownloadProofContract(context),
        const SizedBox(height: 16),
        _buildUploadContract(context),
        const SizedBox(height: 16),
        _buildImportantNotes(),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildContractStatus() {
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.description, color: AppColors.warning),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Contract Status', style: AppTextStyles.titleMedium),
              Text('awaiting signatures', style: AppTextStyles.bodySmall),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: .2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              widget.contract.contractStatus.value,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.warning,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContractDetails(BuildContext context) {
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Contract Details', style: AppTextStyles.titleLarge),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Contract ID', style: AppTextStyles.labelSmall),
                    Text(
                      widget.contract.contractId.toString(),
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text('Duration', style: AppTextStyles.labelSmall),
                    Text(
                      widget.contract.duration,
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoContainer(
            icon: Icons.business,
            title: 'Property',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.contract.propertyInfo.name,
                  style: AppTextStyles.titleSmall,
                ),
                Text(
                  '${widget.contract.propertyInfo.streetAddress}, ${widget.contract.propertyInfo.city}, ${widget.contract.propertyInfo.state}',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'EGP ${widget.contract.propertyInfo.price}/${widget.contract.propertyInfo.rentalDuration}',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildInfoContainer(
                icon: Icons.person_outline,
                title: 'Tenant',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.contract.renterInfo.fullName,
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      widget.contract.renterInfo.email,
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              _buildInfoContainer(
                icon: Icons.person_outline,
                title: 'Owner',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.contract.ownerInfo.fullName,
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      widget.contract.ownerInfo.email,
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoContainer(
            icon: Icons.calendar_today,
            title: 'Rental Period',
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Start Date', style: AppTextStyles.labelSmall),
                      Text(
                        DateFormatter.format(widget.contract.startDate),
                        style: AppTextStyles.titleSmall,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('End Date', style: AppTextStyles.labelSmall),
                      Text(
                        DateFormatter.format(widget.contract.endDate),
                        style: AppTextStyles.titleSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Contract Value',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                    Text(
                      'EGP ${widget.contract.totalContractValue}',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoContainer({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      constraints: const BoxConstraints(minHeight: 100),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: .2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(title, style: AppTextStyles.labelMedium),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildDownloadPdfContract(BuildContext context) {
    final isPending = widget.contract.contractStatus == ContractStatus.pending;
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Download Contract', style: AppTextStyles.titleMedium),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grey.withValues(alpha: .2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (isPending ? AppColors.grey : AppColors.primary)
                            .withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf,
                        color: isPending ? AppColors.grey : AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Rental Agreement. PDF',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: isPending ? AppColors.grey : null,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isPending
                      ? 'You cannot download the contract while it is pending.'
                      : 'Download the rental contract, review all terms carefully, sign it, and upload the signed copy below.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isPending ? AppColors.grey : null,
                  ),
                ),
                const SizedBox(height: 12),
                CustomGeneralButton(
                  text: 'Download Contract',
                  icon: Icons.download,
                  onPressed: isPending
                      ? null
                      : () {
                          context.read<BookingContractCubit>().getContractPdf(
                            contractId: widget.contract.contractId,
                          );
                        },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadProofContract(BuildContext context) {
    final isPending = widget.contract.contractStatus == ContractStatus.pending;
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Download Proof', style: AppTextStyles.titleMedium),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grey.withValues(alpha: .2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (isPending ? AppColors.grey : AppColors.primary)
                            .withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf,
                        color: isPending ? AppColors.grey : AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'OpenTimestamps Proof File',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: isPending ? AppColors.grey : null,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isPending
                      ? 'You cannot download the proof file while the contract is pending.'
                      : 'Download the OpenTimestamps proof file associated with this contract. '
                            'This file can be used to verify the timestamp and integrity of the contract on the blockchain.',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isPending ? AppColors.grey : null,
                  ),
                ),
                const SizedBox(height: 12),
                CustomGeneralButton(
                  text: 'Download Proof',
                  icon: Icons.download,
                  onPressed: isPending
                      ? null
                      : () {
                          context.read<BookingContractCubit>().getContractProof(
                            contractId: widget.contract.contractId,
                          );
                        },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadContract(BuildContext context) {
    final isPending = widget.contract.contractStatus == ContractStatus.pending;
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Verify Contract', style: AppTextStyles.titleMedium),
          const SizedBox(height: 16),
          Text(
            isPending
                ? 'You cannot upload or verify the contract while it is pending.'
                : 'Upload the signed contract to verify it on the blockchain.',
            style: AppTextStyles.bodySmall.copyWith(
              color: isPending ? AppColors.grey : null,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: isPending
                ? null
                : () async {
                    fp.FilePickerResult? result = await fp.FilePicker.pickFiles(
                      type: fp.FileType.custom,
                      allowedExtensions: ['pdf'],
                    );

                    if (result != null && result.files.single.path != null) {
                      setState(() {
                        _selectedFile = File(result.files.single.path!);
                      });
                    }
                  },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isPending
                      ? AppColors.grey.withValues(alpha: .2)
                      : AppColors.grey.withValues(alpha: .5),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.upload_file,
                    size: 48,
                    color: isPending
                        ? AppColors.grey.withValues(alpha: .5)
                        : (_selectedFile != null
                              ? AppColors.primary
                              : AppColors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPending
                        ? 'Upload disabled (Contract Pending)'
                        : (_selectedFile != null
                              ? 'Selected: ${_selectedFile!.path.split('/').last.split('\\').last}'
                              : 'Click to upload signed contract'),
                    style: AppTextStyles.titleSmall.copyWith(
                      color: isPending ? AppColors.grey : null,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    _selectedFile != null ? 'PDF Format' : 'PDF format only',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isPending
                          ? AppColors.grey.withValues(alpha: .5)
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomGeneralButton(
            text: 'Submit Contract',
            onPressed: (isPending || _selectedFile == null)
                ? null
                : () {
                    context.read<BookingContractCubit>().verifyContract(
                      contractId: widget.contract.contractId,
                      file: _selectedFile!,
                    );
                  },
          ),
        ],
      ),
    );
  }

  Widget _buildImportantNotes() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9E6), // Light yellow background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Important Notes',
            style: AppTextStyles.titleMedium.copyWith(
              color: const Color(0xFF8D6E63),
            ),
          ),
          const SizedBox(height: 12),
          _buildBulletPoint(
            'Please read the entire contract carefully before signing',
          ),
          _buildBulletPoint(
            'Both parties must sign the contract for it to be valid',
          ),
          _buildBulletPoint(
            'Keep a copy of the signed contract for your records',
          ),
          _buildBulletPoint(
            'Contact support if you have any questions or concerns',
          ),
          _buildBulletPoint(
            'The contract becomes effective on the start date specified',
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• ',
            style: AppTextStyles.bodyMedium.copyWith(
              color: const Color(0xFF8D6E63),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodyMedium.copyWith(
                color: const Color(0xFF8D6E63),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
