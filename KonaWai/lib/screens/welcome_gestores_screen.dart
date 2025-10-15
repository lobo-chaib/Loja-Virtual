import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// --- SERVIÇO SUPABASE ---
// Centraliza toda a lógica de comunicação com o Supabase
class SupabaseService {
  final SupabaseClient _client;

  SupabaseService() : _client = Supabase.instance.client;

  // Busca todos os dados de uma tabela, ordenados por ID
  Future<List<Map<String, dynamic>>> fetchData(String tableName) async {
    try {
      final response = await _client
          .from(tableName)
          .select()
          .order('id', ascending: true);
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      debugPrint('Erro ao buscar dados: $e');
      rethrow;
    }
  }

  // Atualiza uma linha específica na tabela
  Future<void> updateData(String tableName, int id, Map<String, dynamic> data) async {
    try {
      await _client.from(tableName).update(data).eq('id', id);
    } catch (e) {
      debugPrint('Erro ao atualizar dados: $e');
      rethrow;
    }
  }

  // Deleta uma linha da tabela
  Future<void> deleteData(String tableName, int id) async {
    try {
      await _client.from(tableName).delete().eq('id', id);
    } catch (e) {
      debugPrint('Erro ao deletar dados: $e');
      rethrow;
    }
  }

  // Insere uma nova linha na tabela
  Future<void> insertData(String tableName, Map<String, dynamic> data) async {
    try {
      // Adiciona a data de cadastro automaticamente
      data['cadastro'] = DateTime.now().toIso8601String();
      await _client.from(tableName).insert(data);
    } catch (e) {
      debugPrint('Erro ao inserir dados: $e');
      rethrow;
    }
  }
}

// --- TELA PRINCIPAL DOS GESTORES ---
class WelcomeGestoresScreen extends StatefulWidget {
  final String name;

  const WelcomeGestoresScreen({Key? key, this.name = "Admin"}) : super(key: key);

  @override
  State<WelcomeGestoresScreen> createState() => _WelcomeGestoresScreenState();
}

class _WelcomeGestoresScreenState extends State<WelcomeGestoresScreen> {
  // Função para abrir o modal de gerenciamento de tabelas
  void _showTablesModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _TablesModal(); // O modal é um widget separado
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3DADA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5DFDF),
        title: const Text('Painel do Gestor'),
        actions: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false),
                  child: const Text('Logout', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Olá, Gestor ${widget.name}! Tudo pronto para a gestão!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'JosefinSans',
                fontSize: 32,
                color: Colors.white,
                shadows: [Shadow(offset: Offset(4, 4), blurRadius: 4, color: Colors.black26)],
              ),
            ),
            const SizedBox(height: 24),
            // Cards de resumo... (iguais à versão anterior)
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () => _showTablesModal(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE0B7B5),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18, fontFamily: 'Nunito'),
                ),
                child: const Text('Editar Tabelas'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MODAL DE GERENCIAMENTO DE TABELAS ---
class _TablesModal extends StatefulWidget {
  @override
  __TablesModalState createState() => __TablesModalState();
}

class __TablesModalState extends State<_TablesModal> {
  final SupabaseService _supabaseService = SupabaseService();
  String _selectedTable = 'entregadores';
  Future<List<Map<String, dynamic>>>? _dataFuture;
  List<DataColumn> _columns = [];
  List<DataRow> _rows = [];

  // Mapa para guardar os controladores de texto das células em edição
  final Map<int, Map<String, TextEditingController>> _editingControllers = {};
  int? _editingRowId; // ID da linha que está sendo editada

  @override
  void initState() {
    super.initState();
    _loadTableData(); // Carrega os dados da tabela inicial
  }

  void _loadTableData() {
    setState(() {
      _dataFuture = _supabaseService.fetchData(_selectedTable);
    });
  }

  // Constrói a DataTable a partir dos dados do Supabase
  void _buildDataTable(List<Map<String, dynamic>> data) {
    if (data.isEmpty) {
      _columns = [const DataColumn(label: Text('Aviso'))];
      _rows = [const DataRow(cells: [DataCell(Text('Nenhum dado encontrado.'))])];
      return;
    }

    final columns = data.first.keys.toList();
    _columns = columns.map((col) => DataColumn(label: Text(col, style: const TextStyle(fontWeight: FontWeight.bold)))).toList();
    _columns.add(const DataColumn(label: Text('Ações', style: TextStyle(fontWeight: FontWeight.bold))));

    _rows = data.map((rowData) {
      final int rowId = rowData['id'];
      final isEditing = _editingRowId == rowId;

      // Se estiver editando, inicializa os controllers
      if (isEditing && !_editingControllers.containsKey(rowId)) {
        _editingControllers[rowId] = {
          for (var col in columns)
            if (col != 'id' && col != 'cadastro')
              col: TextEditingController(text: rowData[col]?.toString() ?? '')
        };
      }

      return DataRow(
        cells: [
          ...columns.map((col) {
            if (isEditing && col != 'id' && col != 'cadastro') {
              return DataCell(
                TextField(
                  controller: _editingControllers[rowId]![col],
                  decoration: const InputDecoration(border: UnderlineInputBorder()),
                ),
              );
            }
            return DataCell(Text(rowData[col]?.toString() ?? ''));
          }).toList(),
          DataCell(
            isEditing
                ? Row(
                    children: [
                      ElevatedButton(
                        onPressed: () => _saveRow(rowId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        child: const Text('Salvar'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _cancelEdit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        child: const Text('Cancelar'),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      ElevatedButton(
                        onPressed: () => _editRow(rowId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        child: const Text('Editar'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => _deleteRow(rowId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        child: const Text('Excluir'),
                      ),
                    ],
                  ),
          ),
        ],
      );
    }).toList();
  }

  void _editRow(int rowId) {
    setState(() {
      _editingRowId = rowId;
    });
  }

  void _cancelEdit() {
    setState(() {
      _editingRowId = null;
      _editingControllers.clear();
    });
  }

  Future<void> _saveRow(int rowId) async {
    if (!_editingControllers.containsKey(rowId)) return;

    final updatedData = {
      for (var entry in _editingControllers[rowId]!.entries) entry.key: entry.value.text
    };

    try {
      await _supabaseService.updateData(_selectedTable, rowId, updatedData);
      _cancelEdit();
      _loadTableData();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro atualizado!'), backgroundColor: Colors.green));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro ao salvar: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _deleteRow(int rowId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Exclusão'),
        content: const Text('Tem certeza que deseja apagar este registro?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Apagar', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await _supabaseService.deleteData(_selectedTable, rowId);
        _loadTableData();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro apagado!'), backgroundColor: Colors.green));
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro ao apagar: $e'), backgroundColor: Colors.red));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Gerenciar Tabelas'),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Text('Escolha a tabela:'),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: _selectedTable,
                  items: ['entregadores', 'gestores', 'usuarios']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedTable = value;
                        _editingRowId = null; // Reseta a edição ao trocar de tabela
                        _editingControllers.clear();
                      });
                      _loadTableData();
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Scrollbar(
                thumbVisibility: true,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: FutureBuilder<List<Map<String, dynamic>>>(
                    future: _dataFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text("Erro: ${snapshot.error}"));
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Text('Nenhum dado encontrado.');
                      }

                      _buildDataTable(snapshot.data!);

                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: _columns,
                          rows: _rows,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Fechar'),
        ),
      ],
    );
  }
}