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
<h2>graph</h2>



<div class="col-md-6 mb-4">			
	<div class="card">
		<div class="card-header">
			<h5>월별 거래량 그래프</h5>
		</div>
		<div class="card-body">
			<canvas id="myChart" width="400" height="400"></canvas>			
		</div>
	</div>
</div>



<script>

const apartMonthData=JSON.parse('${apartMonthsJson}')
const monthContractYm=apartMonthData.map(function(a){
	return a.contractYm;
})
const monthTradeCount=apartMonthData.map(function(a){
	return a.tradeCount;
})
const ctx = document.getElementById('myChart').getContext('2d');
new Chart(ctx, {
  type: 'line', // bar, pie, doughnut 등 변경 가능
  data: {
    labels: monthContractYm,
    datasets: [{
      label: '월별 거래량 그래프',
      data: monthTradeCount,
      borderColor: 'blue',
      backgroundColor: 'rgba(54,162,235,0.2)',
      fill: true
    }]
  },
  options: {
    responsive: true,
    plugins: {
      legend: { position: 'top' }
    }
  }
});

</script>

</body>
</html>