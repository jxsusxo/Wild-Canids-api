<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Add New Canid</title>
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

<div class="container mt-3">
  <h1 class="h3">Add a New Canid</h1>

  <form action="/canids/new" method="post" class="mt-3">
    <div class="row g-3">
      <div class="col-md-6">
        <label class="form-label">Name</label>
        <input class="form-control" name="name" required>
      </div>
      <div class="col-md-6">
        <label class="form-label">Species</label>
        <input class="form-control" name="species" required>
      </div>
      <div class="col-md-6">
        <label class="form-label">Image Filename</label>
        <input class="form-control" name="image" placeholder="e.g., gray-wolf.jpg">
      </div>
      <div class="col-12">
        <label class="form-label">Description</label>
        <textarea rows="3" class="form-control" name="description" required></textarea>
      </div>
    </div>

    <div class="mt-3">
      <button class="btn btn-primary" type="submit">Submit</button>
      <a class="btn btn-outline-secondary" href="/canids">Cancel</a>
    </div>
  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>