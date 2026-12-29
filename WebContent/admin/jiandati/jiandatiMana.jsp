<%@ page language="java" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ page isELIgnored="false" %> 
<%@ taglib uri="http://java.fckeditor.net" prefix="FCK"%>
<%
String path = request.getContextPath();
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="pragma" content="no-cache" />
		<meta http-equiv="cache-control" content="no-cache" />
		<meta http-equiv="expires" content="0" />
		<meta http-equiv="keywords" content="keyword1,keyword2,keyword3" />
		<meta http-equiv="description" content="This is my page" />

		<link rel="stylesheet" type="text/css" href="<%=path %>/css/base.css" />
		
		<script language="JavaScript" src="<%=path %>/js/public.js" type="text/javascript"></script>
		<script type="text/javascript" src="<%=path %>/js/tiny_mce/tiny_mce.js"></script>
        <script type="text/javascript">
        
        tinyMCE.init({
			// General options
			mode : "textareas",//匹配模式     textareas：对页面中所有的textareas标签生效
			theme : "advanced",//主题样式
			language : "zh-cn",//语言
			plugins : "autolink,lists,pagebreak,style,layer,table,save,advhr,advimage,advlink,emotions,iespell,inlinepopups,insertdatetime,preview,media,searchreplace,print,contextmenu,paste,directionality,fullscreen,noneditable,visualchars,nonbreaking,xhtmlxtras,template,wordcount,advlist,autosave",

			theme_advanced_toolbar_location : "top",
			theme_advanced_toolbar_align : "left",
			theme_advanced_statusbar_location : "bottom",
			theme_advanced_resizing : true,//是否可拖动

		});
        
        function jiandatiAdd()
        {
           var url="<%=path %>/admin/jiandati/jiandatiAdd.jsp";
           window.location.href=url;
        }
        </script>
       
	</head>

	<body leftmargin="2" topmargin="2" background='<%=path %>/img/allbg.gif'>
				<c:forEach items="${requestScope.jiandatiList}" var="jiandati">
				     <table width="98%" align="center" border="0">
						<tr align='center' bgcolor="#FFFFFF" onMouseMove="javascript:this.bgColor='red';" onMouseOut="javascript:this.bgColor='#FFFFFF';" height="22">
						    <td width="25%" bgcolor="#FFFFFF" align="right">
						         名称：
						    <br /></td>
						    <td width="75%" bgcolor="#FFFFFF" align="left">
						        <input type="text" name="name" value="${jiandati.name }" size="60"/>
						    <br /></td>
						</tr>
						<tr align='center' bgcolor="#FFFFFF" onMouseMove="javascript:this.bgColor='red';" onMouseOut="javascript:this.bgColor='#FFFFFF';" height="22">
						    <td width="25%" bgcolor="#FFFFFF" align="right">
						        答案：
						    <br /></td>
						    <td width="75%" bgcolor="#FFFFFF" align="left">
						        <%-- <FCK:editor instanceName="${jiandati.id }"  basePath="/fckeditor" width="350" height="150" value="${jiandati.daan }" toolbarSet="Basic">
	                            </FCK:editor> --%>
	                            
	                            <textarea  style="width:350px;height:150px" name="${jiandati.id }">
						          ${jiandati.daan }
	                            </textarea>
						    </td>
						</tr>
					 </table>
					 <hr>
				</c:forEach>
			
			<table width='98%'  border='0'style="margin-top:8px;margin-left: 5px;">
			  <tr>
			    <td>
			      <input type="button" value="添加" style="width: 80px;" onclick="jiandatiAdd()" />
			    </td>
			  </tr>
		    </table>
	</body>
</html>
