class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }

  static String? onlyText(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final regex = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
    if (!regex.hasMatch(value)) {
      return 'Solo se permiten letras';
    }
    return null;
  }

  static String? onlyNumbers(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (int.tryParse(value) == null) {
      return 'Debe ser un número entero';
    }
    return null;
  }

  static String? decimal(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (double.tryParse(value) == null) {
      return 'Debe ser un número válido';
    }
    return null;
  }

  static String? date(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final regex = RegExp(r'^\d{2}/\d{2}/\d{4}$');
    if (!regex.hasMatch(value)) {
      return 'Formato válido: dd/mm/yyyy';
    }
    return null;
  }
}
