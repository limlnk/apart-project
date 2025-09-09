<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.0/dist/chart.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
</head>
<body>
<%@ include file="./header.jsp" %>

<h2>chart</h2>

<div class="row">
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>지역별 평균 가격 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart" width="400" height="400"></canvas>			
			</div>
		</div>
	</div>
	
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>평형별 평균 가격 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart2" width="400" height="400"></canvas>				
			</div>
		</div>
	</div>
	
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>지역별 평균 거래량 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart3" width="400" height="400"></canvas>				
			</div>
		</div>
	</div>
	
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>가격대별 거래량 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart4" width="400" height="400"></canvas>				
			</div>
		</div>
	</div>
	
	<div class="col-md-6 mb-4">
		<div class="card">
			<div class="card-header">
				<h5>평형별 거래량 차트</h5>
			</div>
			<div class="card-body">
				<canvas id="myChart5" width="400" height="400"></canvas>				
			</div>
		</div>
	</div>

</div>


<script>

//

const apartRegionData=JSON.parse('${apartRegionJson}');
const regionLocation=apartRegionData.map(function(a){
	return a.location;
});
const regionAvgPrices=apartRegionData.map(function(a){
	return a.avgPrice;
});
const regionTradeCount=apartRegionData.map(function(a){
	return a.tradeCount;
})

const apartAreaData=JSON.parse('${apartAreaJson}');
const areaRange=apartAreaData.map(function(a){
	return a.areaRange;
});
const areaAvgPrices=apartAreaData.map(function(a){
	return a.avgPrice;
});
const areaTradeCount=apartAreaData.map(function(a){
	return a.tradeCount;
});


const apartTradeData=JSON.parse('${apartTradeJson}');
const tradePriceRange=apartTradeData.map(function(a){
	return a.priceRange;
})
const tradeTradeCount=apartTradeData.map(function(a){
	return a.tradeCount;
})


console.log(apartRegionData);
console.log(apartAreaData);

const ctx=document.getElementById('myChart').getContext('2d');
const myChart=new Chart(ctx,{
	type: 'bar',		
	data:{
		labels: regionLocation,
		datasets:[{
			label: '지역별 평균 가격 차트',
			data:regionAvgPrices,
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

///
const ctx2=document.getElementById('myChart2').getContext('2d');
const myChart2=new Chart(ctx2,{
	type: 'bar',		
	data:{
		labels: areaRange,
		datasets:[{
			label: '평형별 평균 가격 차트',
			data:areaAvgPrices,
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

//
const ctx3=document.getElementById('myChart3').getContext('2d');
const myChart3=new Chart(ctx3,{
	type: 'bar',		
	data:{
		labels: regionLocation,
		datasets:[{
			label: '지역별 거래량 차트',
			data: regionTradeCount,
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

//model.addAttribute("apartTradeDtos",apartTradeDtos);
const ctx4=document.getElementById('myChart4').getContext('2d');
const myChart4=new Chart(ctx4,{
	type: 'bar',		
	data:{
		labels: tradePriceRange,
		datasets:[{
			label: '가격대별 거래량 차트',
			data: tradeTradeCount,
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


//model.addAttribute("apartTradeDtos",apartTradeDtos);
const ctx5=document.getElementById('myChart5').getContext('2d');
const myChart5=new Chart(ctx5,{
	type: 'bar',		
	data:{
		labels: areaRange,
		datasets:[{
			label: '폏형별 거래량 차트',
			data: areaTradeCount,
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