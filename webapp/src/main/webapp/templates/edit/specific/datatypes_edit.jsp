<%-- $This file is distributed under the terms of the license in LICENSE$ --%>

<div class="editingForm">

<jsp:include page="/templates/edit/fetch/vertical.jsp"/>

<hr/>
<p/>
<div align=center>
<table class="form-background" border="0" cellpadding="2" cellspacing="2">
<tr valign="bottom" align="center">
	<td>
		<form action="fetch" method="post">
			<input type="submit" class="form-button" value="See All Datatypes" aria-label="See All Datatypes"/>
			<input type="hidden" name="queryspec" value="private_datatypes"/>
			<input type="hidden" name="header" value="titleonly"/>
		</form>
	</td>
	<td valign="bottom" align="center">
		<form action="datatype_retry" method="get">
			<input type="hidden" name="id" value="<%=request.getAttribute("firstvalue")%>"/>
			<input type="submit" class="form-button" value="Edit This Datatype" aria-label="Edit This Datatype"/>
		</form>
	</td>
	<td valign="bottom">
		<form action="datatype_retry" method="get">
			<input type="submit" class="form-button" value="Add New Datatype" aria-label="Add New Datatype"/>
		</form>
	</td>
</tr>
</table>
</div>
</div>
