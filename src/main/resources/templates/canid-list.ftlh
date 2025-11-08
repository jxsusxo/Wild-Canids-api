<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Wild Canids — Home</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    img.card-img-top { height: 160px; object-fit: cover; }
  </style>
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
        <li class="nav-item"><a class="nav-link active" href="/canids">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/canids/new">Add New</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-3">
  <h1 class="h3">Wild Canids</h1>
  <p class="text-muted mb-3">Wolves, foxes, and their relatives.</p>

  <div class="row g-3">
    <#list canidList as canid>
      <div class="col-12 col-sm-6 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="/images/${canid.image?if_exists?default('default.jpg')}" 
               class="card-img-top" 
               alt="${canid.name}">
          <div class="card-body">
            <h5 class="card-title mb-1">${canid.name}</h5>
            <p class="card-text small mb-2">${canid.species} — ${canid.description}</p>
            <a href="/canids/${canid.animalId}" class="btn btn-outline-primary btn-sm">More details</a>
          </div>
        </div>
      </div>
    </#list>

    <#if canidList?size == 0>
      <div class="col-12">
        <div class="alert alert-secondary text-center">No canids found in the database.</div>
      </div>
    </#if>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>