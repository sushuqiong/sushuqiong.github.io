library(ggplot2); library(dplyr); library(sf)
set.seed(201)
mk <- function(rg, n, mx, my) data.frame(Region = rg, x = rnorm(n, mx, .55), y = rnorm(n, my, .55))
vm <- rbind(mk("Asia", 120, 1.2, 1.1), mk("Europe", 90, -1.1, .6),
            mk("Africa", 60, .4, -1.2), mk("America", 70, -.3, -.9))
pts <- st_as_sf(vm, coords = c("x", "y"))
vor <- st_sfc(st_collection_extract(st_voronoi(st_union(pts)), "POLYGON"))
disk <- st_sfc(st_buffer(st_sfc(st_point(c(0, 0))), dist = 2.35))
vc <- suppressWarnings(st_intersection(st_sf(geometry = vor), st_sf(geometry = disk)))
vc <- vc[st_geometry_type(vc) == "POLYGON", ]
hit <- st_intersects(vc, pts)
vc$Region <- vapply(seq_along(hit), function(i) {
  j <- hit[[i]]; if (!length(j)) NA_character_ else vm$Region[j[1]]
}, character(1))
vc <- vc[!is.na(vc$Region), ]
ggplot() +
  geom_sf(data = vc, aes(fill = Region), colour = "white") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227")) +
  theme_void() + theme(legend.title = element_blank())
