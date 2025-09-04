<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.0/dist/chart.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%@ include file="./header.jsp" %>

<h2>chart</h2>

<div class="container">
	<div class="col-md-6">
		<canvas id="myChart" width="400" height="400"></canvas>
	</div>
</div>

<script>

const ctx=document.getElementById('myChart').getContext('2d');
const myChart=new Chart(ctx,{
	type: 'pie',		
	data:{
		labels:['red','blue','yellow','green','purple','orange'],
		datasets:[{
			label: '# of Votes',
			data:[2,2,2,2,2,2],
			backgroundColor:[
				'rgba(255,199,132,1.0)',
				'rgba(255,99,132,0.2)',
				'rgba(255,99,132,0.2)',
				'rgba(255,99,132,1.0)',
				'rgba(255,99,132,0.5)',
				'#0000ff'
			],
			borderColor:[
				'rgba(200,99,232,1.0)',
				'rgba(200,199,9,1.0)',
				'rgba(200,199,50,1.0)',
				'rgba(200,199,100,1.0)',
				'rgba(200,199,150,1.0)',
				'rgba(200,199,232,1.0)',
				
			],
			borderWidth:3
		
		}]
	},
	options:{
		scales:{
			y:{
				beginAtzero:true
			}	
		}	
	}
	

});
</script>
</body>
</html>