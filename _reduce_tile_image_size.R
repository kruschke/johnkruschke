library(magick)

# # Find all PNG files starting with "poem_" and ending with ".png"
# png_files <- list.files(
#   # path = input_dir, 
#   pattern = "^poem_.*\\.png$", 
#   ignore.case = TRUE, 
#   full.names = TRUE
# )
# 
# # Exclude files that already end with "_<digits>.png" (e.g., "_1200.png")
# png_files <- png_files[!grepl("_[0-9]+\\.png$", png_files, ignore.case = TRUE)]

# Find all PNG files starting with "poem_" and ending with "_800.png"
png_files <- list.files(
  # path = input_dir,
  pattern = "^poem_.*\\_800.png$",
  ignore.case = TRUE,
  full.names = TRUE
)


# Loop through each image file:
for (file_path in png_files) {
  
  # Read image:
  img <- image_read(file_path)
  # Get image info:
  img_width <- image_info(img)$width
  
  # If the original is large, rename the original, then create a smaller version:
  if ( img_width > 500 ) {
    
    # Save original with expanded name:
    file.rename(from = file_path, 
                to = sub(pattern = "\\.png$", 
                         replacement = paste0("_", img_width, ".png"), 
                         x = file_path,
                         ignore.case = TRUE) )
    
    # Resize (see `geometry` argument is `image_scale` for more options)
    img_small <- image_scale(img, "500") # first numeral in "WxH" is width
    
    ## Build the new file path inside the output folder
    # out_path <- file.path(output_dir, basename(file_path))
    
    # Save the resized image
    image_write(image = img_small, 
                path = sub("_800\\.png$", ".webp", file_path) , 
                format = "webp",
                quality = 80 )
  }
  
  # Remove objects and run garbage collection to keep RAM usage low
  rm(img, img_small)
  gc(verbose = FALSE)
}

