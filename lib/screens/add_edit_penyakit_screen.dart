import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../blocs/penyakit/penyakit_bloc.dart';
import '../blocs/penyakit/penyakit_event.dart';
import '../blocs/penyakit/penyakit_state.dart';
import '../models/penyakit_model.dart';
import '../models/param_model.dart';

class AddEditPenyakitScreen extends StatefulWidget {
  final PenyakitModel? penyakit;

  const AddEditPenyakitScreen({Key? key, this.penyakit}) : super(key: key);

  @override
  _AddEditPenyakitScreenState createState() => _AddEditPenyakitScreenState();
}

class _AddEditPenyakitScreenState extends State<AddEditPenyakitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _namaIlmiahController = TextEditingController();
  final _penularanController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _referensiController = TextEditingController();
  
  int _selectedKategori = 1;
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.penyakit != null) {
      _populateFields();
    }
  }

  void _populateFields() {
    final penyakit = widget.penyakit!;
    _namaController.text = penyakit.nama;
    _namaIlmiahController.text = penyakit.namaIlmiah;
    _penularanController.text = penyakit.penularan;
    _deskripsiController.text = penyakit.deskripsi;
    _referensiController.text = penyakit.referensi;
    _selectedKategori = penyakit.kategori;
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 80,
      );
      
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final param = PenyakitParam(
        nama: _namaController.text,
        namaIlmiah: _namaIlmiahController.text,
        penularan: _penularanController.text,
        deskripsi: _deskripsiController.text,
        gambar: _selectedImage,
        referensi: _referensiController.text,
        kategori: _selectedKategori,
      );

      if (widget.penyakit != null) {
        // Update existing penyakit
        context.read<PenyakitBloc>().add(
          UpdatePenyakitEvent(id: widget.penyakit!.id, penyakitParam: param),
        );
      } else {
        // Create new penyakit
        context.read<PenyakitBloc>().add(
          CreatePenyakitEvent(penyakitParam: param),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.penyakit != null ? 'Edit Penyakit' : 'Tambah Penyakit',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocConsumer<PenyakitBloc, PenyakitState>(
        listener: (context, state) {
          if (state is PenyakitLoading) {
            setState(() {
              _isLoading = true;
            });
          } else {
            setState(() {
              _isLoading = false;
            });
            
            if (state is PenyakitOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context);
            } else if (state is PenyakitError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Nama Penyakit
                  TextFormField(
                    controller: _namaController,
                    decoration: InputDecoration(
                      labelText: 'Nama Penyakit',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.medical_services),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama penyakit harus diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Nama Ilmiah
                  TextFormField(
                    controller: _namaIlmiahController,
                    decoration: InputDecoration(
                      labelText: 'Nama Ilmiah',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.science),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama ilmiah harus diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Kategori
                  DropdownButtonFormField<int>(
                    value: _selectedKategori,
                    decoration: InputDecoration(
                      labelText: 'Kategori',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.category),
                    ),
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('Menular')),
                      DropdownMenuItem(value: 2, child: Text('Tidak Menular')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedKategori = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Penularan (only show for menular diseases)
                  if (_selectedKategori == 1) ...[
                    TextFormField(
                      controller: _penularanController,
                      decoration: InputDecoration(
                        labelText: 'Cara Penularan',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.transfer_within_a_station),
                      ),
                      maxLines: 2,
                      validator: (value) {
                        if (_selectedKategori == 1 && (value == null || value.isEmpty)) {
                          return 'Cara penularan harus diisi untuk penyakit menular';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Deskripsi
                  TextFormField(
                    controller: _deskripsiController,
                    decoration: InputDecoration(
                      labelText: 'Deskripsi',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.description),
                    ),
                    maxLines: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Deskripsi harus diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Referensi
                  TextFormField(
                    controller: _referensiController,
                    decoration: InputDecoration(
                      labelText: 'Referensi (URL)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.link),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Referensi harus diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Image Picker
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.image),
                          title: const Text('Gambar Penyakit'),
                          trailing: IconButton(
                            icon: const Icon(Icons.camera_alt),
                            onPressed: _pickImage,
                          ),
                        ),
                        if (_selectedImage != null) ...[
                          const Divider(),
                          Container(
                            height: 200,
                            width: double.infinity,
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(_selectedImage!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ] else if (widget.penyakit?.gambar != null) ...[
                          const Divider(),
                          Container(
                            height: 200,
                            width: double.infinity,
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: NetworkImage(widget.penyakit!.gambar!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Submit Button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            widget.penyakit != null ? 'Update Penyakit' : 'Tambah Penyakit',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _namaIlmiahController.dispose();
    _penularanController.dispose();
    _deskripsiController.dispose();
    _referensiController.dispose();
    super.dispose();
  }
}