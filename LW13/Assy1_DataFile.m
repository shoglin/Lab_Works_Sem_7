% Simscape(TM) Multibody(TM) version: 25.2

% This is a model data file derived from a Simscape Multibody Import XML file using the smimport function.
% The data in this file sets the block parameter values in an imported Simscape Multibody model.
% For more information on this file, see the smimport function help page in the Simscape Multibody documentation.
% You can modify numerical values, but avoid any other changes to this file.
% Do not add code to this file. Do not edit the physical units shown in comments.

%%%VariableName:smiData


%============= RigidTransform =============%

%Initialize the RigidTransform structure array by filling in null values.
smiData.RigidTransform(3).translation = [0.0 0.0 0.0];
smiData.RigidTransform(3).angle = 0.0;
smiData.RigidTransform(3).axis = [0.0 0.0 0.0];
smiData.RigidTransform(3).ID = "";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(1).translation = [0 22.190862576716899 -0.49999999999999956];  % mm
smiData.RigidTransform(1).angle = 1.6653345369377348e-16;  % rad
smiData.RigidTransform(1).axis = [-0 -1 0];
smiData.RigidTransform(1).ID = "B[Деталь2^Сборка1-1:-:Деталь3-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [-1.2179146580137967e-13 -2.057631356814047 0.49999999999998818];  % mm
smiData.RigidTransform(2).angle = 3.6351019570465599e-15;  % rad
smiData.RigidTransform(2).axis = [0.27006516846454576 -0.96284204560364761 -4.7261796133860984e-16];
smiData.RigidTransform(2).ID = "F[Деталь2^Сборка1-1:-:Деталь3-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [-5.28929528556273 -1.2272031604814388 -9.0664055129186334];  % mm
smiData.RigidTransform(3).angle = 0.58496457815853709;  % rad
smiData.RigidTransform(3).axis = [0.035473630475555781 -0.91123511443541982 -0.41035617183216699];
smiData.RigidTransform(3).ID = "SixDofRigidTransform[Деталь2^Сборка1-1]";


%============= Solid =============%
%Center of Mass (CoM) %Moments of Inertia (MoI) %Product of Inertia (PoI)

%Initialize the Solid structure array by filling in null values.
smiData.Solid(2).mass = 0.0;
smiData.Solid(2).CoM = [0.0 0.0 0.0];
smiData.Solid(2).MoI = [0.0 0.0 0.0];
smiData.Solid(2).PoI = [0.0 0.0 0.0];
smiData.Solid(2).color = [0.0 0.0 0.0];
smiData.Solid(2).opacity = 0.0;
smiData.Solid(2).ID = "";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 0.004674535517058956;  % kg
smiData.Solid(1).CoM = [4.2261226763483672e-10 10.717847402726754 0];  % mm
smiData.Solid(1).MoI = [0.19794080532185634 0.020935786804245828 0.19898405225930796];  % kg*mm^2
smiData.Solid(1).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(1).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = "Деталь2^Сборка1*:*По умолчанию";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 0.0065346319860324405;  % kg
smiData.Solid(2).CoM = [-4.0850019369566669e-10 10.032208983556835 0.011249794671089825];  % mm
smiData.Solid(2).MoI = [0.30013636857663095 0.04143967734234881 0.3044721411095061];  % kg*mm^2
smiData.Solid(2).PoI = [0.0008887636741553356 0 0];  % kg*mm^2
smiData.Solid(2).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = "Деталь3*:*По умолчанию";


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(1).Rz.Pos = 0.0;
smiData.RevoluteJoint(1).ID = "";

smiData.RevoluteJoint(1).Rz.Pos = 14.088172408685057;  % deg
smiData.RevoluteJoint(1).ID = "[Деталь2^Сборка1-1:-:Деталь3-1]";

