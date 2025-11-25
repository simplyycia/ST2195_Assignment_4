#Radius
r <- 2

#Function to compute the volume of a sphere with radius r
#volume <- function(r, rho) {
#  browser()
#  3/4*pi*r^2 #volume is wrong
#}
# tried volume(2, rho=5) rho is not used in formula
## my version
volume <- function(r) {
  return((4/3)*pi*r^3)
}

#Function to compute the volumes of the spheres with radius r, r^2 and r^3 
#volume_vector <- function(r) {
#  r <- 22 #overwriting r because r is supposed to be an input
#  for(r in 2:4){ #not sure what this is calling
#    volume(r) #calling volume(r) for what
#  }
#}

##my version
volume_vector <- function(r) {
  radii <- c(r, r^2, r^3) #list
  vol <- numeric(length(radii)) #creates empty numeric vector
  for (i in seq_along(radii)) {
    vol[i] <- volume(radii[i])
  }
  return(vol)
}

#Run volume_vector(r) and print the volumes of the spheres with radius r, r^2 and r^3
#volume_vector(r) #nth comes out btw 

r <- 2
print(volume_vector(r))