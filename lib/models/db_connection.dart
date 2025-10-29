import 'package:http/http.dart' as http;
import './question_model.dart';
import 'dart:convert';

class DbConnection {
  final questionsApiUrl = Uri.parse('http://145.79.13.180/api/questions'); // CONTOH URL!

  // Fungsi addQuestion tetap sama (hanya URL diganti ke API endpoint POST)
  Future<void> addQuestion(Question question) async {
    try {
      final response = await http.post(
        questionsApiUrl, // Ganti ke URL endpoint POST jika berbeda
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          // Sesuaikan key ini dengan yang diharapkan API Anda
          'title': question.title,
          'options': question.options,
        }),
      );
      // Tambahkan pengecekan response.statusCode jika perlu
    } catch (error) {
       print('Error adding question: $error');
    }
  }

  // REVISI FUNGSI fetchQuestion
  Future<List<Question>> fetchQuestion() async { // Ubah return type menjadi List<Question>
    try {
      final response = await http.get(questionsApiUrl); // Panggil API Anda

      if (response.statusCode == 200) { // Cek jika request berhasil (OK)
        // 1. Decode response body. API biasanya mengembalikan List
        final List<dynamic> data = json.decode(response.body);

        List<Question> loadedQuestions = [];

        // 2. Loop melalui setiap item dalam List
        for (var questionData in data) {
          // 3. Buat objek Question dari Map
          // PENTING: Pastikan key ('id', 'title', 'options') SESUAI
          // dengan nama kolom di database / nama field di JSON response API Anda
          final question = Question(
            // Asumsi API mengembalikan 'id', konversi ke String jika perlu
            id: questionData['id'].toString(),
            // Asumsi API mengembalikan 'title'
            title: questionData['title'],
            // Asumsi API mengembalikan 'options' sebagai Map
            // Gunakan Map<String, bool>.from untuk memastikan tipe data benar
            options: Map<String, bool>.from(questionData['options']),
          );
          loadedQuestions.add(question);
        }

        print('Fetched ${loadedQuestions.length} questions from API.');
        return loadedQuestions; // Kembalikan list pertanyaan yang sudah di-load

      } else {
        // Jika request gagal (misal: 404 Not Found, 500 Internal Server Error)
        print('Failed to load questions: ${response.statusCode}');
        print('Response: ${response.body}');
        return []; // Kembalikan list kosong
      }
    } catch (error) {
      // Jika terjadi error koneksi atau lainnya
      print('Error fetching questions: $error');
      return []; // Kembalikan list kosong
    }
  }
}