%% Load up pre-built FSAE car
sm_car_load_vehicle_data('sm_car','223');

%% Set tires on axle 1 to Hoosier tires (NOT READY)
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_avon','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA1');
%Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA1');

%% Set tires on axle 2 to Hoosier tires (NOT READY)
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_avon','TireA2');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
%Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA2');
%Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA2');

%% Set power generation to be ideal torque source on rear axle
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Ideal_A2_default');

%% Set driveline to be differential driving rear axle
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'OUR_driveline');

%% Remove Aero devices (change lift to 0 and drag to a lower value) 0
Vehicle.Chassis.Aero.CL.Value = 0;
%From Aerodynamic optimisation of Formula student vehicle using
%computational fluid dynamics by Frankie F. Jackson 0.71
Vehicle.Chassis.Aero.CD.Value = 0.71;
%From CAD OUR2
Vehicle.Chassis.Aero.ARef.Value = 0.951;

%% Remove anti roll bars
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'None','SuspA1');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'None','SuspA2');

%% Execute vehicle config
sm_car_config_vehicle('sm_car',true);

%% Set up an open loop constant input turn maneuver
sm_car_config_maneuver('sm_car','Turn');
Maneuver.Steer.aWheel.Value = [0 0 -1.396 -1.396 0 0];
Maneuver.Steer.t.Value = [0 5 5.2 180 181 200];
Maneuver.Accel.rPedal.Value = [0 0 0.3 0.3 0 0];
Maneuver.Brake.t.Value = [0 12 12.1 190 191 200];
Maneuver.Brake.rPedal.Value = [0 0 0.5 0.5 0 0];
Maneuver.Accel.t.Value = [0 1 1.1 12 12.1 200];
