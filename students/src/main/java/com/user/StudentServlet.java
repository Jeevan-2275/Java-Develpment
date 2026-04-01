package com.user;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class StudentServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private static final String STUDENT_ATTRIBUTE = "studentRecord";
	private static final String VIEW_PATH = "/student.jsp";

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		Student student = getStudentRecord();

		request.setAttribute("student", student);
		request.setAttribute("message", request.getParameter("message"));
		request.setAttribute("status", request.getParameter("status"));

		RequestDispatcher dispatcher = request.getRequestDispatcher(VIEW_PATH);
		dispatcher.forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String methodOverride = request.getParameter("_method");
		if (methodOverride != null) {
			if ("PUT".equalsIgnoreCase(methodOverride)) {
				doPut(request, response);
				return;
			}
			if ("DELETE".equalsIgnoreCase(methodOverride)) {
				doDelete(request, response);
				return;
			}
		}

		Student student = buildStudentFromRequest(request);
		saveStudentRecord(student);
		redirectToView(request, response, "Student record created successfully.", "success");
	}

	@Override
	protected void doPut(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		Student student = buildStudentFromRequest(request);
		saveStudentRecord(student);
		redirectToView(request, response, "Student record updated successfully.", "success");
	}

	@Override
	protected void doDelete(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		getServletContext().removeAttribute(STUDENT_ATTRIBUTE);
		redirectToView(request, response, "Student record deleted successfully.", "success");
	}

	private Student getStudentRecord() {
		return (Student) getServletContext().getAttribute(STUDENT_ATTRIBUTE);
	}

	private void saveStudentRecord(Student student) {
		getServletContext().setAttribute(STUDENT_ATTRIBUTE, student);
	}

	private Student buildStudentFromRequest(HttpServletRequest request) throws IOException {
		Map<String, String> parameters = getRequestParameters(request);

		Student student = new Student();
		student.setName(trim(parameters.get("name")));
		student.setAge(parseInt(parameters.get("age")));
		student.setClassName(trim(parameters.get("className")));
		student.setAcademicYear(trim(parameters.get("academicYear")));
		student.setRollNumber(parseInt(parameters.get("rollNumber")));
		student.setCourse(trim(parameters.get("course")));
		student.setMathMarks(parseInt(parameters.get("mathMarks")));
		student.setScienceMarks(parseInt(parameters.get("scienceMarks")));
		student.setEnglishMarks(parseInt(parameters.get("englishMarks")));
		student.setEmail(trim(parameters.get("email")));
		student.setAddress(trim(parameters.get("address")));
		return student;
	}

	private Map<String, String> getRequestParameters(HttpServletRequest request) throws IOException {
		Map<String, String> parameters = new HashMap<>();

		Map<String, String[]> parameterMap = request.getParameterMap();
		for (Map.Entry<String, String[]> entry : parameterMap.entrySet()) {
			String[] values = entry.getValue();
			if (values != null && values.length > 0) {
				parameters.put(entry.getKey(), values[0]);
			}
		}

		if (!parameters.isEmpty()) {
			return parameters;
		}

		String body = readRequestBody(request);
		if (body.length() == 0) {
			return parameters;
		}

		String[] pairs = body.split("&");
		for (String pair : pairs) {
			if (pair.length() == 0) {
				continue;
			}

			String[] keyValue = pair.split("=", 2);
			String key = URLDecoder.decode(keyValue[0], "UTF-8");
			String value = keyValue.length > 1 ? URLDecoder.decode(keyValue[1], "UTF-8") : "";
			parameters.put(key, value);
		}

		return parameters;
	}

	private String readRequestBody(HttpServletRequest request) throws IOException {
		StringBuilder builder = new StringBuilder();
		BufferedReader reader = request.getReader();
		String line;

		while ((line = reader.readLine()) != null) {
			builder.append(line);
		}

		return builder.toString();
	}

	private int parseInt(String value) {
		if (value == null || value.trim().length() == 0) {
			return 0;
		}

		try {
			return Integer.parseInt(value.trim());
		} catch (NumberFormatException ex) {
			return 0;
		}
	}

	private String trim(String value) {
		return value == null ? "" : value.trim();
	}

	private void redirectToView(HttpServletRequest request, HttpServletResponse response, String message, String status)
			throws IOException {
		String location = request.getContextPath() + "/student?status="
				+ URLEncoder.encode(status, "UTF-8") + "&message=" + URLEncoder.encode(message, "UTF-8");
		response.sendRedirect(location);
	}
}
