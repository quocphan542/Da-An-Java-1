<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@page import="com.may.entity.Account"%>



<!DOCTYPE HTML>
<html lang="en" xmlns:th="http://www.thymeleaf.org">
<head>
<meta charset="UTF-8" />
<title>Index</title>
    <link rel="stylesheet" href="<c:url value = '/css/style.css'/>" />
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

</head>
<body>



<jsp:include page="_header.jsp" />

<%
Account user = (Account) session.getAttribute("login");
%>
<script type="text/javascript">
	let isLogIn =
<%=user != null ? true : false%>
	
</script>

<div class="small-container">
	<h2 class="title">Featured Products</h2>
	<div class="row">
		<c:forEach var="item" items="${items}">

			<div class="col-4">
				<a href="products_detal?masp=${item.id}"><img
						src="/images/product/${item.image}"></a> <a
					href="products_detail"><h4>${item.name}</h4></a>
					<div class="rating">
						<i class="fa fa-star">${item.id}</i> <i class="fa fa-star"></i> <i
							class="fa fa-star"></i>${item.createDate} <i class="fa fa-star"></i>
						<i class="fa fa-star-o"></i>
					</div>
					<p class="price">${item.price} $</p>
			</div>
		</c:forEach>
	</div>
</div>

<!-- <!-- ------------ offer -------------- -->
<!--     <div class="offer">
        <div class="small-container">
            <div class="row">
                <div class="col-2"><img src="images/pr12.jpg" class="offer-img"> </div>
                <div class="col-2">
                    <p>nhà thiết kế Gareth Pugh </p>
                    <h1>Khẩu trang cao cấp SN9</h1>
                    <small>
                        The Mi Smart Band 4 features a 39.9% larger (than Mi Band 4) AMOLED color full-touch display
                        with
                        adjustable brightness, so everything is clear as can be</small>
                    <a href="" class="btn">Buy Now &#8594;</a>
                </div>
            </div>
        </div>
    </div> --> -->

 <!-- ------------ testimonial -------------- -->
    <div class="testimonial">
        <div class="small-container">
            <div class="row">
                <div class="col-3">
                    <i class="fa fa-qoute-lef"></i>
                    <p>Không riêng gì gumla bản mô hình này hoàn thiện cực kì chi tiết khiến cho ttas cả các bộ phận gắn liền với nhau </p>
                    <div class="rating">
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star-o"></i>
                    </div>
                    <img src="images/1001.jpg">
                    <h3>Mô hình Furta</h3>
                </div>
                <div class="col-3">
                    <i class="fa fa-qoute-lef"></i>
                    <p>Đây là mô hình mang đậm chất quí phái . Thu hút những tinh tế mang lại vẻ đẹp trọn vẹn nhất</p>
                    <div class="rating">
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star-o"></i>
                    </div>
                    <img src="images/1004.jpg">
                    <h3>Mô hình Nankai</h3>
                </div>

                <div class="col-3">
                    <i class="fa fa-qoute-lef"></i>
                    <p>Tên đầy đủ của Kina ekata Nó được sản xuất tại China và lấy ý tưởng từ bộ anime Huyền thoại Shintaka</p>
                    <div class="rating">
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star"></i>
                        <i class="fa fa-star-o"></i>
                    </div>
                    <img src="images/1003.jpg">
                    <h3>Mô hình ekata</h3>
                </div>
            </div>
        </div>
    </div>


<jsp:include page="_footer.jsp" />


</body>
</html>



