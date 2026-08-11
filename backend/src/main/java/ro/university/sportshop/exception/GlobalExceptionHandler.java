package ro.university.sportshop.exception;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.dao.DataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.MissingServletRequestParameterException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.http.converter.HttpMessageNotReadableException;
import ro.university.sportshop.dto.ApiError;

import java.time.LocalDateTime;
import java.util.stream.Collectors;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(DataAccessException.class)
    public ResponseEntity<ApiError> handleDataAccess(DataAccessException ex, HttpServletRequest request) {
        String message = rootMessage(ex);
        if (message.contains("INSUFFICIENT_STOCK")) {
            return error(HttpStatus.CONFLICT, "INSUFFICIENT_STOCK", cleanMessage(message), request);
        }
        if (message.contains("INCOMPLETE_QUESTIONNAIRE")) {
            return error(HttpStatus.BAD_REQUEST, "INCOMPLETE_QUESTIONNAIRE", cleanMessage(message), request);
        }
        if (message.contains("PACKAGE_NOT_FOUND_OR_FORBIDDEN")) {
            return error(HttpStatus.FORBIDDEN, "PACKAGE_NOT_FOUND_OR_FORBIDDEN", cleanMessage(message), request);
        }
        if (message.contains("EMPTY_ORDER")) {
            return error(HttpStatus.BAD_REQUEST, "EMPTY_ORDER", cleanMessage(message), request);
        }
        if (message.contains("INVALID_ORDER_ITEM")) {
            return error(HttpStatus.BAD_REQUEST, "INVALID_ORDER_ITEM", cleanMessage(message), request);
        }
        if (message.contains("PRODUCT_NOT_AVAILABLE")) {
            return error(HttpStatus.BAD_REQUEST, "PRODUCT_NOT_AVAILABLE", cleanMessage(message), request);
        }
        return error(HttpStatus.INTERNAL_SERVER_ERROR, "DATABASE_ERROR", cleanMessage(message), request);
    }

    @ExceptionHandler({IllegalArgumentException.class, MissingServletRequestParameterException.class, HttpMessageNotReadableException.class})
    public ResponseEntity<ApiError> handleBadRequest(Exception ex, HttpServletRequest request) {
        return error(HttpStatus.BAD_REQUEST, "BAD_REQUEST", ex.getMessage(), request);
    }

    @ExceptionHandler(ForbiddenException.class)
    public ResponseEntity<ApiError> handleForbidden(ForbiddenException ex, HttpServletRequest request) {
        return error(HttpStatus.FORBIDDEN, "FORBIDDEN", ex.getMessage(), request);
    }

    @ExceptionHandler(NotFoundException.class)
    public ResponseEntity<ApiError> handleNotFound(NotFoundException ex, HttpServletRequest request) {
        return error(HttpStatus.NOT_FOUND, "NOT_FOUND", ex.getMessage(), request);
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiError> handleValidation(MethodArgumentNotValidException ex, HttpServletRequest request) {
        String message = ex.getBindingResult().getFieldErrors().stream()
                .map(err -> err.getField() + ": " + err.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return error(HttpStatus.BAD_REQUEST, "VALIDATION_ERROR", message, request);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiError> handleGeneral(Exception ex, HttpServletRequest request) {
        return error(HttpStatus.INTERNAL_SERVER_ERROR, "INTERNAL_ERROR", ex.getMessage(), request);
    }

    private ResponseEntity<ApiError> error(HttpStatus status, String code, String message, HttpServletRequest request) {
        return ResponseEntity.status(status)
                .body(new ApiError(code, message, LocalDateTime.now(), request.getRequestURI()));
    }

    private String rootMessage(Throwable throwable) {
        Throwable current = throwable;
        while (current.getCause() != null) {
            current = current.getCause();
        }
        return current.getMessage() == null ? throwable.getMessage() : current.getMessage();
    }

    private String cleanMessage(String message) {
        if (message == null) {
            return "Eroare necunoscuta";
        }
        int whereIndex = message.indexOf("Where:");
        return whereIndex >= 0 ? message.substring(0, whereIndex).trim() : message.trim();
    }
}
