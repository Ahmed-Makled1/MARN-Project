enum ServiceResultType {
  success,
  created,
  invalidInput,
  unauthorized,
  notFound,
  conflict,
  internalError,
  badRequest,
  forbidden,
  requiresTwoFactor,
}

extension ServiceResultTypeX on ServiceResultType {
  String get value {
    switch (this) {
      case ServiceResultType.success:
        return "Success";
      case ServiceResultType.created:
        return "Created";
      case ServiceResultType.invalidInput:
        return "InvalidInput";
      case ServiceResultType.unauthorized:
        return "Unauthorized";
      case ServiceResultType.notFound:
        return "NotFound";
      case ServiceResultType.conflict:
        return "Conflict";
      case ServiceResultType.internalError:
        return "InternalError";
      case ServiceResultType.badRequest:
        return "BadRequest";
      case ServiceResultType.forbidden:
        return "Forbidden";
      case ServiceResultType.requiresTwoFactor:
        return "RequiresTwoFactor";
    }
  }
}
