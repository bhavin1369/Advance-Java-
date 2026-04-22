<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Generate Bill - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/sidebar.jsp" %>
        <main class="main-content">
            <header class="header">
                <h2>Create New Bill</h2>
            </header>

            <form action="billing" method="post">
                <div class="card">
                    <h3>Customer Details</h3>
                    <div class="form-group">
                        <label>Select Customer</label>
                        <select name="customerId" required>
                            <option value="">-- Choose Customer --</option>
                            <c:forEach var="c" items="${customers}">
                                <option value="${c.id}">${c.name} (${c.phone})</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="card" style="margin-top: 1.5rem;">
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <h3>Items</h3>
                        <button type="button" class="btn btn-success" style="width: auto;" onclick="addRow()">+ Add Item</button>
                    </div>
                    <table id="billTable">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Total</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class="item-row">
                                <td>
                                    <select name="productId[]" class="product-select" required onchange="updateRow(this)">
                                        <option value="" data-price="0">-- Select Product --</option>
                                        <c:forEach var="p" items="${products}">
                                            <option value="${p.id}" data-price="${p.price}">${p.name} ($${p.price})</option>
                                        </c:forEach>
                                    </select>
                                </td>
                                <td class="item-price">$0.00</td>
                                <td>
                                    <input type="number" name="quantity[]" value="1" min="1" required style="width: 80px;" oninput="updateRow(this)">
                                </td>
                                <td class="item-total">$0.00</td>
                                <td></td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr>
                                <th colspan="3" style="text-align: right;">Grand Total:</th>
                                <th id="grandTotal" style="font-size: 1.25rem; color: var(--primary-color);">$0.00</th>
                                <th></th>
                            </tr>
                        </tfoot>
                    </table>
                    <div style="margin-top: 1.5rem; text-align: right;">
                        <button type="submit" class="btn btn-primary" style="width: 200px;">Generate & Save Bill</button>
                    </div>
                </div>
            </form>
        </main>
    </div>

    <script>
        function updateRow(element) {
            const row = element.closest('tr');
            const select = row.querySelector('.product-select');
            const price = parseFloat(select.options[select.selectedIndex].getAttribute('data-price')) || 0;
            const quantity = parseInt(row.querySelector('input[name="quantity[]"]').value) || 0;
            
            const total = price * quantity;
            row.querySelector('.item-price').innerText = '$' + price.toFixed(2);
            row.querySelector('.item-total').innerText = '$' + total.toFixed(2);
            
            calculateGrandTotal();
        }

        function calculateGrandTotal() {
            let total = 0;
            document.querySelectorAll('.item-total').forEach(el => {
                total += parseFloat(el.innerText.replace('$', '')) || 0;
            });
            document.getElementById('grandTotal').innerText = '$' + total.toFixed(2);
        }

        function addRow() {
            const tbody = document.querySelector('#billTable tbody');
            const newRow = tbody.rows[0].cloneNode(true);
            newRow.querySelectorAll('input').forEach(i => i.value = 1);
            newRow.querySelectorAll('select').forEach(s => s.selectedIndex = 0);
            newRow.querySelector('.item-price').innerText = '$0.00';
            newRow.querySelector('.item-total').innerText = '$0.00';
            
            const deleteBtn = document.createElement('button');
            deleteBtn.type = 'button';
            deleteBtn.className = 'btn';
            deleteBtn.style.backgroundColor = '#ef4444';
            deleteBtn.style.color = '#fff';
            deleteBtn.style.padding = '5px 10px';
            deleteBtn.innerText = 'Remove';
            deleteBtn.onclick = function() {
                newRow.remove();
                calculateGrandTotal();
            };
            newRow.cells[4].appendChild(deleteBtn);
            
            tbody.appendChild(newRow);
        }
    </script>
</body>
</html>
