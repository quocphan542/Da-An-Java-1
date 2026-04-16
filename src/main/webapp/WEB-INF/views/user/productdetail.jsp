<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<!DOCTYPE HTML>
<html lang="en" xmlns:th="http://www.thymeleaf.org">
<head>
<meta charset="UTF-8" />
<title>Products</title>
<link rel="stylesheet" href="<c:url value = '/css/style.css'/>" />

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
</head>

</head>
<body>

	<jsp:include page="_menu.jsp" />
	<div class="small-container single-product">
		<div class="row">
			<div class="col-2">
				<img src="images/${item.image}" width="100%" id="productImg">

				<div class="small-img-row">
					<div class="small-img-rol">
						<img src="images/${item.image}" width="100%" class="small-img">
					</div>
					<div class="small-img-rol">
						<img src="images/gl3.jpg" width="100%" class="small-img">
					</div>
					<div class="small-img-rol">
						<img src="images/gl4.jpg" width="100%" class="small-img">
					</div>
				</div>

			</div>
			
			<div class="col-2" data-id='${item.id}' data-price='${item.price}' data-name='${item.name}' data-img='${item.image}' data-catname='${item.category.name}'>
				<p>${item.category.name}</p>
				<h1>${item.name}</h1>
				<h4 class="price">${item.price} $</h4>
				<select id='size'>
					<option>Select Size</option>
					<option>XXL</option>
					<option>XL</option>
					<option>Large</option>
					<option>Medium</option>
					<option>Small</option>
					</section>
					<input type="number" value="1" id='amount' onchange='cart.amountValidation(event)'>
					<button class="btn" onclick='cart.add(this)'>Add To Card</button>
					<h3>
						Product Detail <i class="fa fa-indent"></i>
					</h3>
					<br>
					<p>Tất cả các mặt hàng được kiểm duyệt một cách tốt nhất để đưa đến tay người tiêu dùng, thay vào đó chúng tôi nhận hoàn trả khi sản phẩm có sự cố.</p>
			</div>
		</div>
	</div>

	
	<jsp:include page="_footer.jsp" />
	
</body>
</html>