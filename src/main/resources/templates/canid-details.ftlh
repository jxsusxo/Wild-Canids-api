<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>${canid.name} — Details</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg bg-body-tertiary">
  <div class="container-fluid">
    <a class="navbar-brand" href="/canids">Wild Canids</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
      data-bs-target="#nav" aria-controls="nav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="nav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link" href="/canids">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/canids/new">Add New</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <h1 class="h3 mb-3">${canid.name}</h1>
  <img src="/images/${canid.image?if_exists?default('default.jpg')}"
       alt="${canid.name}"
       class="img-fluid rounded border mb-3"
       style="max-width:600px;">

  <p class="text-muted">${canid.species}</p>
  <p>${canid.description}</p>

  <div class="mt-4">
    <a href="/canids/update/${canid.animalId}" class="btn btn-outline-primary btn-sm">Edit</a>
    <a href="/canids/delete/${canid.animalId}" class="btn btn-outline-danger btn-sm">Delete</a>
    <a href="/canids" class="btn btn-outline-secondary btn-sm">← Back to Gallery</a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>