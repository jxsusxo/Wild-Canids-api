<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Update Canid</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg bg-body-tertiary">
  <div class="container-fluid">
    <a class="navbar-brand" href="/canids">Wild Canids</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="nav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link" href="/canids">Home</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <h1 class="h4 mb-3">Update Canid</h1>
  <form action="/canids/update" method="post">
    <input type="hidden" name="animalId" value="${canid.animalId!}">
    <div class="mb-3">
      <label class="form-label">Name</label>
      <input class="form-control" name="name" value="${canid.name!}" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Species</label>
      <input class="form-control" name="species" value="${canid.species!}" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Image Filename</label>
      <input class="form-control" name="image" value="${canid.image!}" placeholder="e.g., gray-wolf.jpg">
    </div>
    <div class="mb-3">
      <label class="form-label">Description</label>
      <textarea class="form-control" name="description" rows="3" required>${canid.description!}</textarea>
    </div>
    <button class="btn btn-primary" type="submit">Save Changes</button>
    <a href="/canids" class="btn btn-outline-secondary">Cancel</a>
  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>