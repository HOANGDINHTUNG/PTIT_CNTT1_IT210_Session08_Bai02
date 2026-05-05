Phần 1 — Phân tích

Lý do hệ thống vẫn quăng lỗi 400 Bad Request dù đã có:

if (bindingResult.hasErrors()) {
return "employee-form";
}

là vì trong Spring MVC, BindingResult phải đặt ngay sau tham số được validate.

Sai thường gặp:

@PostMapping("/employees/add")
public String addEmployee(
@Valid @ModelAttribute("employee") EmployeeDto employeeDto,
Model model,
BindingResult bindingResult
) {
if (bindingResult.hasErrors()) {
return "employee-form";
}

    return "redirect:/employees";
}

Sai ở chỗ:

@Valid @ModelAttribute("employee") EmployeeDto employeeDto
Model model
BindingResult bindingResult

BindingResult bị đặt sau Model, nên Spring không gắn lỗi validation vào bindingResult.

Kết quả là khi HR nhập tuổi 16, lỗi validation không được xử lý trong controller mà bị Spring ném ra ngoài thành lỗi 400 Bad Request.

Cách đúng:

@Valid @ModelAttribute(...) EmployeeDto employeeDto
BindingResult bindingResult
Model model