// 工具函数
const Util = {
    // 获取上下文路径
    getContextPath: function() {
        return window.location.pathname.substring(0, window.location.pathname.indexOf("/", 2)) || "";
    },

    // Ajax请求封装
    ajax: function(url, options) {
        return new Promise(function(resolve, reject) {
            const xhr = new XMLHttpRequest();
            const method = options.method || "GET";
            const data = options.data || null;

            xhr.open(method, url, true);
            xhr.setRequestHeader("Content-Type", "application/json");

            xhr.onload = function() {
                if (xhr.status >= 200 && xhr.status < 300) {
                    try {
                        resolve(JSON.parse(xhr.responseText));
                    } catch (e) {
                        resolve(xhr.responseText);
                    }
                } else {
                    reject(new Error("Request failed: " + xhr.status));
                }
            };

            xhr.onerror = function() {
                reject(new Error("Network error"));
            };

            if (method === "POST" || method === "PUT") {
                xhr.send(JSON.stringify(data));
            } else {
                xhr.send();
            }
        });
    },

    // 显示提示信息
    showMessage: function(message, type) {
        const msgDiv = document.createElement("div");
        msgDiv.className = "alert alert-" + (type || "success");
        msgDiv.textContent = message;

        const container = document.querySelector(".container");
        if (container) {
            container.insertBefore(msgDiv, container.firstChild);
            setTimeout(function() {
                msgDiv.remove();
            }, 3000);
        }
    },

    // 确认对话框
    confirm: function(message) {
        return confirm(message);
    },

    // URL参数解析
    getQueryParams: function() {
        const params = {};
        const searchParams = new URLSearchParams(window.location.search);
        for (const [key, value] of searchParams.entries()) {
            params[key] = value;
        }
        return params;
    }
};

// 表单验证
const FormValidator = {
    // 验证是否为空
    isEmpty: function(value) {
        return !value || value.trim() === "";
    },

    // 验证邮箱格式
    isEmail: function(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    },

    // 验证手机号
    isPhone: function(phone) {
        const re = /^1[3-9]\d{9}$/;
        return re.test(phone);
    },

    // 显示字段错误
    showFieldError: function(field, message) {
        field.classList.add("error");
        let errorSpan = field.nextElementSibling;
        if (!errorSpan || !errorSpan.classList.contains("error-message")) {
            errorSpan = document.createElement("span");
            errorSpan.className = "error-message";
            field.parentNode.insertBefore(errorSpan, field.nextSibling);
        }
        errorSpan.textContent = message;
    },

    // 清除字段错误
    clearFieldError: function(field) {
        field.classList.remove("error");
        const errorSpan = field.nextElementSibling;
        if (errorSpan && errorSpan.classList.contains("error-message")) {
            errorSpan.remove();
        }
    }
};

// 页面初始化
document.addEventListener("DOMContentLoaded", function() {
    // 自动隐藏提示消息
    const alerts = document.querySelectorAll(".alert");
    alerts.forEach(function(alert) {
        setTimeout(function() {
            alert.style.opacity = "0";
            setTimeout(function() {
                alert.remove();
            }, 300);
        }, 3000);
    });

    // 表单提交确认
    const forms = document.querySelectorAll("form[data-confirm]");
    forms.forEach(function(form) {
        form.addEventListener("submit", function(e) {
            const message = form.getAttribute("data-confirm");
            if (!confirm(message)) {
                e.preventDefault();
            }
        });
    });

    // 删除链接确认
    const deleteLinks = document.querySelectorAll("a[data-delete]");
    deleteLinks.forEach(function(link) {
        link.addEventListener("click", function(e) {
            const message = link.getAttribute("data-delete") || "确定要删除吗？";
            if (!confirm(message)) {
                e.preventDefault();
            }
        });
    });
});

// 导出到全局
window.Util = Util;
window.FormValidator = FormValidator;
