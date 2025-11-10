<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.SpecialistDao" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="com.entity.Specalist" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Add Doctor</title>
  <%@ include file="../component/allcss.jsp" %>

  <style>
    .paint-card {
      box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
      border-radius: 10px;
      padding: 20px;
    }
  </style>
</head>
<body>

  <%@ include file="navbar.jsp" %>
  
  <div class="container-fluid p-3">
    <div class="row justify-content-center">
      <div class="col-md-6 col-lg-5">
        <div class="card paint-card">
          <div class="card-body">
            <h3 class="text-center mb-4">Add Doctor</h3>

            <c:if test="${not empty errorMsg}">
              <div class="alert alert-danger text-center">${errorMsg}</div>
              <c:remove var="errorMsg" scope="session" />
            </c:if>

            <c:if test="${not empty succMsg}">
              <div class="alert alert-success text-center">${succMsg}</div>
              <c:remove var="succMsg" scope="session" />
            </c:if>

            <form action="../addDoctor" method="post">
              <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="fullname" class="form-control" placeholder="Enter full name" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Date of Birth</label>
                <input type="date" name="dob" class="form-control" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Qualification</label>
                <input type="text" name="qualification" class="form-control" placeholder="Enter qualification" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Specialist</label>
                <select name="spec" class="form-control" required>
                  <option value="">-- Select Specialist --</option>
                  <%
                    SpecialistDao dao = new SpecialistDao(DBConnect.getConn());
                    List<Specalist> list = dao.getAllSpecialist();
                    if (list != null && !list.isEmpty()) {
                      for (Specalist s : list) {
                  %>
                      <option value="<%= s.getSpecialistName() %>"><%= s.getSpecialistName() %></option>
                  <%
                      }
                    } else {
                  %>
                      <option disabled>No specialists available</option>
                  <%
                    }
                  %>
                </select>
              </div>

              <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Mobile Number</label>
                <input type="text" name="mobno" class="form-control" pattern="\\d{10}" title="Enter a valid 10-digit number" placeholder="Enter mobile number" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password (min 6 characters)" minlength="6" required>
              </div>

              <div class="d-flex justify-content-between">
                <button type="submit" class="btn btn-primary">Submit</button>
                <a href="doctor_detail.jsp" class="btn btn-secondary">Cancel</a>
              </div>
            </form>

          </div>
        </div>
      </div>
    </div>
  </div>

</body>
</html>
