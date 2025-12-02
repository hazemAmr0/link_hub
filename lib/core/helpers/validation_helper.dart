class ValidationHelper {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    }
    
    // Trim whitespace
    final email = value.trim();
    
    if (email.isEmpty) {
      return 'Please enter an email';
    }
    
    // Simple and reliable email validation
    if (!email.contains('@')) {
      return 'Please enter a valid email';
    }
    
    final parts = email.split('@');
    if (parts.length != 2) {
      return 'Please enter a valid email';
    }
    
    final localPart = parts[0];
    final domainPart = parts[1];
    
    if (localPart.isEmpty || domainPart.isEmpty) {
      return 'Please enter a valid email';
    }
    
    if (!domainPart.contains('.')) {
      return 'Please enter a valid email';
    }
    
    final domainParts = domainPart.split('.');
    if (domainParts.any((part) => part.isEmpty)) {
      return 'Please enter a valid email';
    }
    
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    return null;
  }

  static String? validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }
}