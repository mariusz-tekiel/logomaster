// (tu wklej Twój istniejący kod jQuery)
$(document).ready(function() {
        // Smooth scrolling
        $('a[href^="#"]').on('click', function(event) {
            event.preventDefault();
            var target = $(this.getAttribute('href'));
            if (target.length) {
                $('html, body').animate({
                    scrollTop: target.offset().top - 80
                }, 1000);
            }
        });

        // Form validation and submission
        $('#contact-form').on('submit', function(e) {
            // prosta walidacja kliencka; jeśli są błędy -> zatrzymaj
            var isValid = true;

            // czyść tylko błędy pól, nie globalne komunikaty z serwera
            $('.field-error').hide();

            var requiredFields = ['company_name', 'contact_person', 'email', 'industry', 'budget', 'description'];
            requiredFields.forEach(function(field) {
                var $el = $('#' + field);
                var value = ($el.val() || '').trim();
                if (!value) {
                    $('#' + field + '_error').show();
                    isValid = false;
                }
            });

            var email = ($('#email').val() || '').trim();
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email && !emailRegex.test(email)) {
                $('#email_error').text('Podaj prawidłowy adres email').show();
                isValid = false;
            }

            // jeśli niepoprawne – zatrzymaj submit
            if (!isValid) {
                e.preventDefault();
            }
            // jeśli poprawne – pozwól iść normalnym POST-em do PHP (bez AJAX)
        });


        // Real-time validation
        $('input, select, textarea').on('blur', function() {
            var field = $(this);
            var fieldName = field.attr('name');
            var value = field.val().trim();
            
            if (field.prop('required') && !value) {
                $('#' + fieldName + '_error').show();
            } else {
                $('#' + fieldName + '_error').hide();
            }

            // Email validation on blur
            if (fieldName === 'email' && value) {
                var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!emailRegex.test(value)) {
                    $('#email_error').text('Podaj prawidłowy adres email').show();
                } else {
                    $('#email_error').hide();
                }
            }
        });

        // Animation on scroll
        $(window).on('scroll', function() {
            $('.service-card').each(function() {
                var elementTop = $(this).offset().top;
                var elementBottom = elementTop + $(this).outerHeight();
                var viewportTop = $(window).scrollTop();
                var viewportBottom = viewportTop + $(window).height();

                if (elementBottom > viewportTop && elementTop < viewportBottom) {
                    $(this).addClass('animate');
                }
            });
        });
    });

// Test-only export (harmless in prod)
window.App = window.App || {};
window.App._test = {
emailRegex: /^[^\s@]+@[^\s@]+\.[^\s@]+$/,
validateRequiredFields: function(doc){
const required=['company_name','contact_person','email','industry','budget','description'];
const res={};
required.forEach(id=>{const el=doc.getElementById(id); res[id]=!!(el&&(el.value||'').trim());});
return res;
}
};