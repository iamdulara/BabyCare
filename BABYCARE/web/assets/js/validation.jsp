/* Baby Care - client side validation (Synopsis 6.6: Scripting = JavaScript) */
document.addEventListener('DOMContentLoaded', function () {

    // DOB / illness date cannot be in the future
    document.querySelectorAll('input[name="dob"], input[name="illnessDate"]')
        .forEach(function (el) { el.max = new Date().toISOString().split('T')[0]; });

    // Password strength + confirm match
    ['signupForm', 'resetForm', 'changeForm'].forEach(function (id) {
        var f = document.getElementById(id);
        if (!f) return;
        f.addEventListener('submit', function (e) {
            var pw = f.querySelector('input[name="password"], input[name="newPassword"]');
            var cf = f.querySelector('input[name="confirmPassword"]');
            if (!pw || !cf) return;
            var strong = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$/;
            if (!strong.test(pw.value)) {
                e.preventDefault();
                alert('Password must be 8+ characters with 1 uppercase, 1 lowercase and 1 digit.');
                pw.focus(); return;
            }
            if (pw.value !== cf.value) {
                e.preventDefault();
                alert('Passwords do not match.');
                cf.focus();
            }
        });
    });

    // Mobile / contact fields: digits only, max 10
    document.querySelectorAll('input[name="mobile"], input[name="phone"], input[name="phoneNo"], input[name="contact"]')
        .forEach(function (el) {
            el.addEventListener('input', function () {
                this.value = this.value.replace(/\D/g, '').slice(0, 10);
            });
        });

    // Delete confirmation (Module 14)
    document.querySelectorAll('form.confirm-delete').forEach(function (f) {
        f.addEventListener('submit', function (e) {
            if (!confirm('Are you sure you want to delete this record? This cannot be undone.'))
                e.preventDefault();
        });
    });
});