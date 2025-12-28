package registrationNewUser;

import java.util.Random;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.text.ParseException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import oracle.jdbc.OracleConnection;
import oracle.jdbc.OraclePreparedStatement;

public class reg_new_fd extends HttpServlet {
    String vNAME, vEMAIL, vGEN, vPASSWORD, vPHONE, vNOMINEE, vACCOUNT_TYPE, vDURATION, vAMOUNT;

    // STEP 1: DECLARING ORACLE OBJECTS
    OracleConnection oconn;
    OraclePreparedStatement ops;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        HttpSession sess = request.getSession(false);
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        try {
            if (sess != null) {
                vNAME = sess.getAttribute("fname").toString();
                vEMAIL = sess.getAttribute("femail").toString();
                vPHONE = sess.getAttribute("fphone").toString();
                vAMOUNT = sess.getAttribute("famount").toString();
                vDURATION = sess.getAttribute("fduration").toString();
            }
        } catch (Exception ex) {
            response.sendRedirect("/online-banking-system/HTML/ALERT/session_error.html");

        }

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<body>");

            try {
                Random random = new Random();

                int accNum = random.nextInt(999999 - 111111) + 111111;

                int duration = Integer.parseInt(vDURATION);
                int amount = Integer.parseInt(vAMOUNT);

                double beforeAmt = amount - (amount * 0.02);
                int beforeAmount = (int) beforeAmt;

                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());

                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "BANK",
                        "DATABASE");

                // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                ops = (OraclePreparedStatement) oconn.prepareCall(
                        "INSERT INTO FIXED_DEPOSIT(NAME,ACCOUNT_NUMBER,PHONE,EMAIL,DEPOSIT_AMOUNT,DURATION_YEAR,AFTER_MATURITY,BEFORE_MATURITY) values(?,?,?,?,?,?,?,?)");

                // STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)

                ops.setString(1, vNAME);
                ops.setInt(2, accNum);

                ops.setString(3, vPHONE);
                ops.setString(4, vEMAIL);

                ops.setString(5, vAMOUNT);
                ops.setString(6, vDURATION);
                if (duration == 1) {
                    int time = 1;
                    double afterAmt = amount * (Math.pow((1 + 0.03), time)) - amount;
                    double Amtafter = amount + afterAmt;
                    double amountValue = Math.floor(Amtafter);
                    int amountafter = (int) amountValue;

                    ops.setInt(7, amountafter);
                } else if (duration == 2) {
                    int time = 2;
                    double afterAmt = amount * (Math.pow((1 + 0.05), time)) - amount;
                    double Amtafter = amount + afterAmt;
                    double amountValue = Math.floor(Amtafter);
                    int amountafter = (int) amountValue;

                    ops.setInt(7, amountafter);
                } else if (duration == 3) {
                    int time = 3;
                    double afterAmt = amount * (Math.pow((1 + 0.07), time)) - amount;
                    double Amtafter = amount + afterAmt;
                    double amountValue = Math.floor(Amtafter);
                    int amountafter = (int) amountValue;

                    ops.setInt(7, amountafter);
                }

                ops.setInt(8, beforeAmount);

                // STEP 7: EXECUTING THE QUERY
                int x = ops.executeUpdate();

                if (x > 0) {
                    sess.setAttribute("userAcc", accNum);

                    RequestDispatcher rd = request.getRequestDispatcher("/accDetailsFD");
                    rd.forward(request, response);

                } else {
                    String msg = "Registration Failed .<br>Something error occured.<br>Please Try again later...";
                    String pathLink = "/online-banking-system/Logout";
                    String title = "Registration Failed";
                    String navtitle = "Registration Failed";
                    String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                    request.setAttribute("data", msg);
                    request.setAttribute("pathLink", pathLink);
                    request.setAttribute("title", title);
                    request.setAttribute("navtitle", navtitle);
                    request.setAttribute("modalImgPath", modalImgPath);

                    RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                    rd.forward(request, response);

                }

                // STEP 8: CLOSING THE ORACLE OBJECTS
                ops.close();
                oconn.close();

            }

            // STEP 9: FORMATTING THE CATCH CLAUSE
            catch (SQLException ex) {
                String msg = "Registration Failed .<br>You already have an Account.";
                String pathLink = "/online-banking-system/Logout";
                String title = "Registration Failed";
                String navtitle = "Registration Failed";
                String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                rd.forward(request, response);
            }

            out.println("</head>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the
    // + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request  servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(reg_new_fd.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request  servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(reg_new_fd.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}