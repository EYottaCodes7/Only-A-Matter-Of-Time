float population = 5; //starting population 
float growthRate = 1.5f; //Growth rate of 1.5x per step
float foodSupply = 500; //Total food supply
float foodPerTermite = 5; //food consumption per termite per step
float foodProduced = 5;
float IncreasedConsum = -5;

//calculating total food consumption of termite per step
float PopFoodConsum = population*foodPerTermite;
float SpecGrowthRate = population*growthRate;

float TotalFoodConsum = (SpecGrowthRate*foodPerTermite) + PopFoodConsum; //Total food consumption of the termite per step
float PopulationStep = foodSupply/TotalFoodConsum;
println ("Population step of the termites: " + PopulationStep);
for (int x = 0; x <= PopulationStep; x++){
population += SpecGrowthRate;
}
//foodSupply += foodProduced;
//foodSupply += IncreasedConsum;

for (int i = 0; i <= foodSupply; i += TotalFoodConsum) {
  float RemianedFoodSupply = foodSupply - i;
  if ( i==0) {
    println ("Current food supply " + RemianedFoodSupply);
  }
  else {
    println ("Remianing food supply until the termite get out of food " + RemianedFoodSupply);
  }
  } 
