package app.gotrip.common.error;

import lombok.extern.slf4j.Slf4j;
import org.jspecify.annotations.NonNull;
import org.jspecify.annotations.Nullable;
import org.springframework.http.*;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

import java.util.List;
import java.util.Map;
import java.util.Objects;

@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    @ExceptionHandler(NotFoundException.class)
    public ResponseEntity<Object> handleNotFoundException() {
        ProblemDetail problemDetail = ProblemDetail.forStatus(HttpStatusCode.valueOf(404));
        problemDetail.setTitle("ไม่พบข้อมูล");
        problemDetail.setDetail("ข้อมูลที่คุณค้นหาไม่พบ กรุณาตรวจสอบและลองใหม่อีกครั้ง");
        return ResponseEntity.status(404).body(problemDetail);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Object> handleInternalException(Exception ex) {
        log.error(ex.getMessage(), ex);
        ProblemDetail problemDetail = ProblemDetail.forStatus(HttpStatusCode.valueOf(500));
        problemDetail.setTitle("เกิดข้อผิดพลาด");
        problemDetail.setDetail("เกิดข้อผิดพลาดภายในระบบ กรุณาลองใหม่อีกครั้ง");
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(problemDetail);
    }

    @Override
    protected @Nullable ResponseEntity<Object> handleMethodArgumentNotValid(
        MethodArgumentNotValidException ex,
        @NonNull HttpHeaders headers,
        @NonNull HttpStatusCode status,
        @NonNull WebRequest request) {
        ProblemDetail problemDetail = ex.getBody();

        problemDetail.setDetail("ข้อมูลที่ส่งมาไม่ถูกต้อง กรุณาตรวจสอบรายละเอียดและลองใหม่อีกครั้ง");
        List<Map<String, String>> errors =
            ex.getBindingResult().getFieldErrors().stream()
                .map(fieldError ->
                    Map.of(
                        "field",
                        fieldError.getField(),
                        "message",
                        Objects.requireNonNullElse(fieldError.getDefaultMessage(), "ข้อมูลไม่ถูกต้อง")))
                .toList();
        problemDetail.setProperty("errors", errors);
        return handleExceptionInternal(ex, problemDetail, headers, status, request);
    }
}
