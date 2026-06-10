include <BOSL2/std.scad>

base_width = 170;
base_length = 220;
base_height = 20;

angle = 5;
bottom_rounding = 20;
depth_of_keyboard_well = 11.78;
cable_hole_width = 30;
top_bottom_max_offset=tan(5)/2*base_length;
round_chamfer_radius = 6;
wrist_wrest_height = 81;
wrist_wrest_max_width = 124;
magnet_radius = 3.2;
magnet_depth = 2.2;

module create_shell(shell_height, rounding_radius) {
    difference(){
        union(){
            extension_height=base_length-bottom_rounding-90;
            //core rectangle
            color([0.5,0.5,0])
            translate([0,-extension_height/2+5,0])
            cuboid([base_width,extension_height,shell_height], rounding=rounding_radius);

            //bottom edge
            translate([-base_width/2+bottom_rounding,-(base_length-100-bottom_rounding),0])
            cyl(l=shell_height, d=bottom_rounding*2 , rounding=rounding_radius);
            translate([base_width/2-bottom_rounding,-(base_length-100-bottom_rounding),0])
            cyl(l=shell_height, d=bottom_rounding*2 , rounding=rounding_radius);
            translate([0,-(base_length-100-bottom_rounding),0])
            cuboid([base_width-bottom_rounding*1.5,bottom_rounding*2,shell_height], rounding=rounding_radius);

            //top edge
            translate([-50,38,0])
            cuboid([30,65,shell_height],rounding=rounding_radius);
            
            difference(){
                union(){
                    translate([60,25,0])
                    cuboid([50,85,shell_height],rounding=rounding_radius);
                    rotate([0,0,-2])
                    difference(){
                        translate([10,50,0])
                        scale([1,0.4,1])
                        cyl(l=shell_height, r=80,rounding=rounding_radius);
                        translate([75,0,-shell_height/2])
                        cube([50,65,shell_height]);
                        translate([-70,38,-shell_height/2])
                        cube([10,25,shell_height]);
                    }
                }
            }
            difference(){
                //left side taper
                rotate([0,0,-50])
                translate([-40,-50,0])
                cuboid([30,65,shell_height],rounding=rounding_radius);
                translate([-95,-15,0])
                cube([30,40,shell_height],true);
            }
            //bottom center
            translate([-50,-10,-shell_height/2])
            cube([120,45,shell_height]);
        }
    }
}

module half_case() {
    difference() {
        union() {
            //bottom case
            create_shell(base_height, round_chamfer_radius);

            //top case
            translate([0,0,0])
            difference() {
                rotate([angle,0,0])
                create_shell(base_height+top_bottom_max_offset, round_chamfer_radius);
                translate([0,-15,-base_height/2])
                cube([base_width+5,base_length+15,base_height+top_bottom_max_offset],true);
            } 
        }//join the top and bottom
        
        //cutout hole for kyria
        color([1,0,0])
        rotate([-angle,0,180])
        translate([-78,-75,base_height/2+5-depth_of_keyboard_well])
        scale([1.005,1.005,1])
        linear_extrude(height=base_height+20,convexity=10,slices=20)
        {
            import("path5.svg");
        }
        
        //cutout for cables & trackpad
        rotate([angle,0,0])
        translate([-base_width/2+17,25,base_height/2-depth_of_keyboard_well+5.05])
        cube([30,54,20]);
        
         //bottom hole
        rotate([angle,0,0])
        translate([4,27,-base_height/2+4])
        cyl(l=base_height, r=25, rounding=-10); 
        
        //relief for silicone feet
        translate([-65,-95,-base_height/2-1])
        cylinder(h=2,r=10.5);

        translate([65,-95,-base_height/2-1])
        cylinder(h=2,r=10.5);

        translate([65,50,-base_height/2-1])
        cylinder(h=2,r=10.5);

        translate([-45,50,-base_height/2-1])
        cylinder(h=2,r=10.5);
     
        //wrist rest
        rotate([angle,0,0])
        translate([165,-175,10])
        scale([0.985,0.985,1])
        rotate([0,0,90])
        linear_extrude(height=base_height+20,convexity=10,slices=20)
        {
            import("Wrist_rest-noHoles.svg");
        } 
        
        //dygma wrist rest magnet holes
        rotate([angle,0,0])
        translate([56,-86, 15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);

        rotate([angle,0,0])
        translate([-30,-78.5, 15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);

        rotate([angle,0,0])
        translate([26,-45,15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);
        
        // pop out hole for wrist rest
        //bottom hole
        rotate([angle,0,0])
        translate([10,-70,-base_height/2+12])
        cyl(l=base_height+1, r=15, rounding=-8); 
    }
}

half_case();
translate([-200,0,0])
mirror([1,0,0])
{
     half_case();
}

