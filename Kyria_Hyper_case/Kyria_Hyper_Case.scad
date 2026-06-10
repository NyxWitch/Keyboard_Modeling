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
magnet_radius = 3.1;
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

module half_case(right_side) {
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
            import("/home/nyx/Projects/Keyboards/3D Models/path5.svg");
        }
        
        //cable ports   
        rotate([angle,0,0])
        translate([-base_width/2+20,40,base_height/2-depth_of_keyboard_well/2+2.5])
        rotate([0,90,0])
        scale([1,cable_hole_width/depth_of_keyboard_well,1])
        cylinder(h=20,r=depth_of_keyboard_well/2);
        
        rotate([angle,0,0])
        translate([-base_width/2+28,55,base_height/2-depth_of_keyboard_well+4])
        cube([16,24,10]);
        
        if(right_side) {
            //trackpad cutout
            rotate([angle,0,0])
            translate([-88+8+19,48,15-6-magnet_depth])
            cylinder(h=20, r=26);
            rotate([angle,0,0])
            translate([-base_width/2+28,55,base_height/2-depth_of_keyboard_well+4])
            cube([16,24,20]);
        }
        
         //bottom hole
        rotate([angle,0,0])
        translate([0,40,-base_height/2+5])
        cyl(l=base_height+1, r=15, rounding=-8); 
     
        //wrist rest
        rotate([angle,0,0])
        translate([165,-175,10])
        scale([0.985,0.985,1])
        rotate([0,0,90])
        linear_extrude(height=base_height+20,convexity=10,slices=20)
        {
            import("/home/nyx/Projects/Keyboards/3D Models/Wrist_rest-noHoles.svg");
        } 
        
        rotate([angle,0,0])
        translate([56,-86, 15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);

        rotate([angle,0,0])
        translate([-30,-78.5, 15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);

        rotate([angle,0,0])
        translate([26,-45,15-6-magnet_depth])
        cylinder(h=20, r=magnet_radius);

        //import("/home/nyx/Projects/Keyboards/3D Models/IMG_20260605_162052505_1780669364_solid_10mm.stl");
    }
}

half_case(true);
translate([-200,0,0])
mirror([1,0,0])
{
     half_case(false);
}

/*
//top of case reference plane
    color([0,0,1])
    rotate([angle,0,0])        
    translate([0,0,base_height/2])
    cube([base_width+5,base_length+5,0.5],true);
*/
/*
//for comparison
translate([-200,0,0])
import("/home/nyx/Projects/Keyboards/3D Models/Elora+Hyper+Case/Right Bottom.3mf");
translate([-200,0,8])
import("/home/nyx/Projects/Keyboards/3D Models/Elora+Hyper+Case/Right Top.3mf");

//*/

