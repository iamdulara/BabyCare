
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Child Photo Gallery"/>
</jsp:include>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<style>
    .gallery-page {
        padding: 20px;
    }

    .gallery-card {
        background: var(--card-bg, #fff);
        border: 1px solid #dce7f3;
        border-radius: 12px;
        padding: 22px;
        margin-bottom: 22px;
    }

    .gallery-header-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
        flex-wrap: wrap;
        margin-bottom: 18px;
    }

    .gallery-heading {
        margin: 0 0 8px;
    }

    .gallery-subtitle {
        color: #64748b;
        margin: 0;
    }

    .gallery-upload-button {
        background: #087eb8;
        color: white;
        border: none;
        padding: 12px 18px;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
    }

    .gallery-upload-button:hover {
        background: #075f91;
    }

    .gallery-upload-form {
        display: none;
        gap: 16px;
        max-width: 600px;
        margin-top: 20px;
    }

    .gallery-upload-form.show {
        display: grid;
    }

    .gallery-upload-form label {
        display: block;
        font-weight: 600;
        margin-bottom: 7px;
    }

    .gallery-upload-form input,
    .gallery-upload-form select,
    .gallery-upload-form textarea {
        width: 100%;
        box-sizing: border-box;
        padding: 11px;
        border: 1px solid #d1dce8;
        border-radius: 8px;
    }

    .gallery-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(240px, 280px));
        gap: 18px;
    }

    .gallery-photo-card {
        border: 1px solid #dce7f3;
        border-radius: 12px;
        overflow: visible;
        background: #fff;
        position: relative;
    }

    .gallery-photo-image {
        width: 100%;
        height: 250px;
        object-fit: cover;
        display: block;
        border-radius: 12px 12px 0 0;
        background: #f1f5f9;
    }

    .gallery-photo-content {
        padding: 14px;
    }

    .gallery-child-id {
        font-size: 13px;
        color: #64748b;
        overflow-wrap: anywhere;
        margin-bottom: 8px;
    }

    .gallery-caption {
        font-weight: 600;
        color: #173c67;
        margin: 8px 0;
        overflow-wrap: anywhere;
        min-height: 22px;
    }

    .gallery-date {
        font-size: 12px;
        color: #64748b;
        margin: 8px 0 14px;
    }

    .gallery-card-actions {
        display: flex;
        gap: 10px;
        align-items: center;
    }

    .gallery-edit-button {
        flex: 1;
        padding: 10px;
        background: #eaf5ff;
        color: #087eb8;
        border: 1px solid #38a3ed;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
    }

    .gallery-edit-button:hover {
        background: #d9edff;
    }

    .gallery-menu-wrap {
        position: relative;
    }

    .gallery-menu-button {
        width: 42px;
        height: 42px;
        border: none;
        border-radius: 8px;
        background: #eef2f7;
        color: #334155;
        cursor: pointer;
        font-size: 22px;
    }

    .gallery-menu-button:hover {
        background: #dce5ef;
    }

    .gallery-dropdown {
        display: none;
        position: absolute;
        right: 0;
        bottom: 48px;
        width: 165px;
        background: white;
        border: 1px solid #dce7f3;
        border-radius: 10px;
        box-shadow: 0 8px 24px rgba(0,0,0,.12);
        z-index: 50;
        padding: 6px;
    }

    .gallery-dropdown.show {
        display: block;
    }

    .gallery-dropdown-item {
        display: block;
        width: 100%;
        text-align: left;
        padding: 10px;
        background: white;
        border: none;
        border-radius: 7px;
        cursor: pointer;
        font-weight: 600;
    }

    .gallery-dropdown-item:hover {
        background: #f1f5f9;
    }

    .gallery-dropdown-delete {
        color: #dc2626;
    }

    .gallery-empty {
        padding: 30px;
        text-align: center;
        border: 1px dashed #cbd5e1;
        border-radius: 12px;
        color: #64748b;
    }

    .gallery-message {
        padding: 12px;
        margin-bottom: 15px;
        border-radius: 8px;
    }

    .gallery-success {
        background: #dcfce7;
        color: #166534;
    }

    .gallery-error {
        background: #fee2e2;
        color: #991b1b;
    }

    /* MODAL */

    .gallery-modal-overlay {
        display: none;
        position: fixed;
        inset: 0;
        background: rgba(15, 23, 42, .55);
        z-index: 9999;
        align-items: center;
        justify-content: center;
        padding: 20px;
        overflow-y: auto;
    }

    .gallery-modal-overlay.show {
        display: flex;
    }

    .gallery-modal {
        width: 100%;
        max-width: 850px;
        background: white;
        border-radius: 14px;
        box-shadow: 0 20px 60px rgba(0,0,0,.25);
        overflow: hidden;
        margin: auto;
    }

    .gallery-modal-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 25px;
        border-bottom: 1px solid #e2e8f0;
    }

    .gallery-modal-header h3 {
        margin: 0;
        color: #173c67;
    }

    .gallery-modal-close {
        border: none;
        background: transparent;
        font-size: 25px;
        cursor: pointer;
        color: #64748b;
    }

    .gallery-modal-body {
        padding: 25px;
    }

    .gallery-modal-layout {
        display: grid;
        grid-template-columns: minmax(200px, 260px) 1fr;
        gap: 25px;
        align-items: start;
    }

    .gallery-modal-image {
        width: 100%;
        height: 260px;
        object-fit: cover;
        border-radius: 10px;
        background: #f1f5f9;
    }

    .gallery-modal-form {
        display: grid;
        gap: 16px;
    }

    .gallery-modal-form label {
        display: block;
        font-weight: 600;
        margin-bottom: 7px;
        color: #334155;
    }

    .gallery-modal-form input,
    .gallery-modal-form textarea {
        width: 100%;
        box-sizing: border-box;
        padding: 12px;
        border: 1px solid #d1dce8;
        border-radius: 8px;
    }

    .gallery-modal-form textarea {
        resize: vertical;
        min-height: 110px;
    }

    .gallery-modal-form input[readonly] {
        background: #eef2f7;
        color: #64748b;
    }

    .gallery-caption-counter {
        text-align: right;
        font-size: 12px;
        color: #64748b;
        margin-top: 5px;
    }

    .gallery-modal-footer {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        gap: 10px;
        padding: 18px 25px;
        border-top: 1px solid #e2e8f0;
        flex-wrap: wrap;
    }

    .gallery-modal-footer button {
        padding: 11px 16px;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
    }

    .gallery-cancel-button {
        background: #eef2f7;
        color: #334155;
        border: 1px solid #cbd5e1;
    }

    .gallery-delete-modal-button {
        background: #dc2626;
        color: white;
        border: none;
    }

    .gallery-save-button {
        background: #087eb8;
        color: white;
        border: none;
    }

    .gallery-delete-modal-button:hover {
        background: #b91c1c;
    }

    .gallery-save-button:hover {
        background: #075f91;
    }

    @media(max-width: 650px) {
        .gallery-page {
            padding: 10px;
        }

        .gallery-card {
            padding: 15px;
        }

        .gallery-grid {
            grid-template-columns: 1fr;
        }

        .gallery-modal-layout {
            grid-template-columns: 1fr;
        }

        .gallery-modal-image {
            height: 220px;
        }

        .gallery-modal-body {
            padding: 18px;
        }

        .gallery-modal-header,
        .gallery-modal-footer {
            padding: 15px;
        }
    }
</style>

<div class="gallery-page">

    <div class="gallery-card">

        <div class="gallery-header-row">

            <div>
                <h2 class="gallery-heading">My Child Photos</h2>

                <p class="gallery-subtitle">
                    Upload, view and manage your child's photos and memories.
                </p>
            </div>

            <button type="button"
                    class="gallery-upload-button"
                    onclick="toggleUploadForm()">
                + Upload Photo
            </button>

        </div>

        <!-- SUCCESS MESSAGES -->

        <c:if test="${param.success eq 'upload'}">
            <div class="gallery-message gallery-success">
                Photo uploaded successfully!
            </div>
        </c:if>

        <c:if test="${param.success eq 'edit'}">
            <div class="gallery-message gallery-success">
                Photo caption updated successfully!
            </div>
        </c:if>

        <c:if test="${param.success eq 'delete'}">
            <div class="gallery-message gallery-success">
                Photo deleted successfully!
            </div>
        </c:if>

        <!-- ERROR MESSAGES -->

        <c:if test="${param.error eq 'caption'}">
            <div class="gallery-message gallery-error">
                Caption cannot exceed 255 characters.
            </div>
        </c:if>

        <c:if test="${param.error eq 'invalid'}">
            <div class="gallery-message gallery-error">
                Invalid gallery request.
            </div>
        </c:if>

        <c:if test="${param.error eq 'notfound'}">
            <div class="gallery-message gallery-error">
                Photo not found or you are not authorized.
            </div>
        </c:if>

        <!-- UPLOAD FORM -->

        <form id="galleryUploadForm"
              class="gallery-upload-form"
              action="${ctx}/user/gallery-upload"
              method="post"
              enctype="multipart/form-data">

            <input type="hidden" name="csrfToken"
                   value="<c:out value='${csrfToken}'/>"/>

            <input type="hidden" name="tabId"
                   value="<c:out value='${param.tabId}'/>"/>

            <div>
                <label for="childId">Select Child</label>

                <select name="childId" id="childId" required>
                    <option value="">-- Select Child --</option>

                    <c:forEach items="${children}" var="ch">
                        <option value="${ch.childId}">
                            <c:out value="${ch.firstName}"/>
                            (<c:out value="${ch.childId}"/>)
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div>
                <label for="photo">Choose Photo</label>

                <input type="file"
                       name="photo"
                       id="photo"
                       accept="image/jpeg,image/png,image/webp"
                       required/>
            </div>

            <div>
                <label for="uploadCaption">Photo Caption</label>

                <textarea name="caption"
                          id="uploadCaption"
                          rows="3"
                          maxlength="255"
                          placeholder="Write something about this photo..."></textarea>
            </div>

            <div>
                <button type="submit" class="gallery-upload-button">
                    Upload Photo
                </button>
            </div>

        </form>

        <hr style="border:none;border-top:1px solid #e2e8f0;margin:20px 0;"/>

        <!-- PHOTO GRID -->

        <c:choose>

            <c:when test="${not empty galleryPhotos}">

                <div class="gallery-grid">

                    <c:forEach items="${galleryPhotos}" var="photo">

                        <div class="gallery-photo-card">

                            <img class="gallery-photo-image"
                                 src="${ctx}/gallery-image/${photo.imagePath}"
                                 alt="Child gallery photo"
                                 loading="lazy"/>

                            <div class="gallery-photo-content">

                                <div class="gallery-child-id">
                                    Child ID:
                                    <c:out value="${photo.childId}"/>
                                </div>

                                <div class="gallery-caption">
                                    <c:choose>
                                        <c:when test="${not empty photo.caption}">
                                            <c:out value="${photo.caption}"/>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="color:#94a3b8;font-weight:normal;">
                                                No caption
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="gallery-date">
                                    <c:out value="${photo.uploadedAt}"/>
                                </div>

                                <div class="gallery-card-actions">

                                    <!-- EDIT BUTTON -->

                                    <button type="button"
                                            class="gallery-edit-button"
                                            onclick="openEditModal(
                                                this.dataset.id,
                                                this.dataset.child,
                                                this.dataset.caption,
                                                this.dataset.image
                                            )"
                                            data-id="<c:out value='${photo.galleryId}'/>"
                                            data-child="<c:out value='${photo.childId}'/>"
                                            data-caption="<c:out value='${photo.caption}'/>"
                                            data-image="${ctx}/gallery-image/${photo.imagePath}">
                                        &#9998; Edit
                                    </button>

                                    <!-- THREE DOT MENU -->

                                    <div class="gallery-menu-wrap">

                                        <button type="button"
                                                class="gallery-menu-button"
                                                onclick="togglePhotoMenu(this)"
                                                aria-label="Photo options">
                                            &#8942;
                                        </button>

                                        <div class="gallery-dropdown">

                                            <button type="button"
                                                    class="gallery-dropdown-item"
                                                    onclick="viewPhoto(this.dataset.image)"
                                                    data-image="${ctx}/gallery-image/${photo.imagePath}">
                                                &#128065; View Photo
                                            </button>

                                            <form action="${ctx}/user/gallery-delete"
                                                  method="post"
                                                  onsubmit="return confirm('Are you sure you want to delete this photo?');">

                                                <input type="hidden" name="csrfToken"
                                                       value="<c:out value='${csrfToken}'/>"/>

                                                <input type="hidden" name="tabId"
                                                       value="<c:out value='${param.tabId}'/>"/>

                                                <input type="hidden" name="galleryId"
                                                       value="<c:out value='${photo.galleryId}'/>"/>

                                                <button type="submit"
                                                        class="gallery-dropdown-item gallery-dropdown-delete">
                                                    &#128465; Delete Photo
                                                </button>

                                            </form>

                                        </div>

                                    </div>

                                </div>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="gallery-empty">
                    <h3>No Photos Uploaded Yet</h3>
                    <p>Your uploaded child photos will appear here.</p>
                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>

<!-- EDIT PHOTO MODAL -->

<div id="galleryEditModal" class="gallery-modal-overlay">

    <div class="gallery-modal">

        <div class="gallery-modal-header">

            <h3>Edit Photo Details</h3>

            <button type="button"
                    class="gallery-modal-close"
                    onclick="closeEditModal()">
                &times;
            </button>

        </div>

        <div class="gallery-modal-body">

            <div class="gallery-modal-layout">

                <div>
                    <img id="editPhotoPreview"
                         class="gallery-modal-image"
                         src=""
                         alt="Photo preview"/>
                </div>

                <div>

                    <form id="galleryEditForm"
                          class="gallery-modal-form"
                          action="${ctx}/user/gallery-edit"
                          method="post">

                        <input type="hidden" name="csrfToken"
                               value="<c:out value='${csrfToken}'/>"/>

                        <input type="hidden" name="tabId"
                               value="<c:out value='${param.tabId}'/>"/>

                        <input type="hidden" name="galleryId"
                               id="editGalleryId"/>

                        <div>
                            <label for="editChildId">Child ID</label>

                            <input type="text"
                                   id="editChildId"
                                   readonly/>
                        </div>

                        <div>
                            <label for="editCaption">Caption</label>

                            <textarea name="caption"
                                      id="editCaption"
                                      maxlength="255"
                                      oninput="updateCaptionCounter()"></textarea>

                            <div class="gallery-caption-counter">
                                <span id="captionCounter">0</span> / 255
                            </div>
                        </div>

                    </form>

                </div>

            </div>

        </div>

        <div class="gallery-modal-footer">

            <button type="button"
                    class="gallery-cancel-button"
                    onclick="closeEditModal()">
                Cancel
            </button>

            <!-- DELETE FROM MODAL -->

            <form id="galleryDeleteModalForm"
                  action="${ctx}/user/gallery-delete"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to permanently delete this photo?');">

                <input type="hidden" name="csrfToken"
                       value="<c:out value='${csrfToken}'/>"/>

                <input type="hidden" name="tabId"
                       value="<c:out value='${param.tabId}'/>"/>

                <input type="hidden" name="galleryId"
                       id="deleteGalleryId"/>

                <button type="submit"
                        class="gallery-delete-modal-button">
                    &#128465; Delete Photo
                </button>

            </form>

            <!-- SAVE -->

            <button type="submit"
                    form="galleryEditForm"
                    class="gallery-save-button">
                &#128190; Save Changes
            </button>

        </div>

    </div>

</div>

<script>

    function toggleUploadForm() {
        const form = document.getElementById("galleryUploadForm");
        form.classList.toggle("show");

        if (form.classList.contains("show")) {
            form.scrollIntoView({
                behavior: "smooth",
                block: "nearest"
            });
        }
    }

    function togglePhotoMenu(button) {

        const currentMenu = button.nextElementSibling;

        document.querySelectorAll(".gallery-dropdown").forEach(function(menu) {
            menu.classList.remove("show");
        });

        if (currentMenu) {
            currentMenu.classList.toggle("show");
        }
    }

    function openEditModal(id, childId, caption, image) {

        document.getElementById("editGalleryId").value = id;
        document.getElementById("deleteGalleryId").value = id;

        document.getElementById("editChildId").value = childId;
        document.getElementById("editCaption").value = caption || "";

        document.getElementById("editPhotoPreview").src = image;

        updateCaptionCounter();

        document.getElementById("galleryEditModal").classList.add("show");

        document.body.style.overflow = "hidden";
    }

    function closeEditModal() {

        document.getElementById("galleryEditModal").classList.remove("show");

        document.body.style.overflow = "";
    }

    function updateCaptionCounter() {

        const caption = document.getElementById("editCaption").value;

        document.getElementById("captionCounter").textContent =
            caption.length;
    }

    function viewPhoto(image) {

        window.open(image, "_blank");
    }

    document.addEventListener("click", function(event) {

        if (!event.target.closest(".gallery-menu-wrap")) {

            document.querySelectorAll(".gallery-dropdown").forEach(function(menu) {
                menu.classList.remove("show");
            });

        }

    });

    document.getElementById("galleryEditModal").addEventListener(
        "click",
        function(event) {

            if (event.target === this) {
                closeEditModal();
            }

        }
    );

    document.addEventListener("keydown", function(event) {

        if (event.key === "Escape") {
            closeEditModal();
        }

    });

</script>

<jsp:include page="/includes/footer.jsp"/>
