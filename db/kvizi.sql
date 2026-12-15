-- =====================================================
-- BlenderSchool: quizzes (one quiz at the end of every module)
-- Loaded automatically by js/db.js if the tables do not exist yet,
-- so saved accounts and progress are kept.
-- =====================================================

-- Quiz questions: 4 options (A-D), one correct answer and a short explanation
CREATE TABLE IF NOT EXISTS kviz_vprasanje (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_modula INT NOT NULL,
    vprasanje TEXT NOT NULL,
    moznost_a VARCHAR(255) NOT NULL,
    moznost_b VARCHAR(255) NOT NULL,
    moznost_c VARCHAR(255) NOT NULL,
    moznost_d VARCHAR(255) NOT NULL,
    pravilni CHAR(1) NOT NULL CHECK (pravilni IN ('A', 'B', 'C', 'D')),
    razlaga TEXT,
    vrstni_red INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_modula) REFERENCES modul(id) ON DELETE CASCADE
);

-- Quiz results: one row = one finished attempt
CREATE TABLE IF NOT EXISTS rezultat_kviza (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_uporabnika INT NOT NULL,
    id_modula INT NOT NULL,
    tocke INT NOT NULL,
    vseh INT NOT NULL,
    datum DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_uporabnika) REFERENCES uporabnik(id) ON DELETE CASCADE,
    FOREIGN KEY (id_modula) REFERENCES modul(id) ON DELETE CASCADE
);

INSERT INTO kviz_vprasanje (id_modula, vprasanje, moznost_a, moznost_b, moznost_c, moznost_d, pravilni, razlaga, vrstni_red) VALUES
-- 1 Interface Basics
(1, 'What is Blender?', 'A kitchen mixer', 'A web browser', 'A free program for making 3D models and animations', 'A music player', 'C', 'Blender is a free and open-source 3D program. You can model, texture, light, render and animate in it.', 1),
(1, 'Which part of Blender shows a list of all objects in the scene?', 'The Timeline', 'The Render button', 'The Trash bin', 'The Outliner', 'D', 'The Outliner is in the top right corner. Click a name there to select that object.', 2),
(1, 'Which mouse button do you hold and drag to rotate (orbit) the view?', 'You cannot rotate the view', 'The middle mouse button (scroll wheel)', 'None, you use the keyboard only', 'Double click with the right button', 'B', 'Hold the middle mouse button and drag to orbit. Scroll the wheel to zoom.', 3),
(1, 'Which key moves (grabs) the selected object?', 'F12', 'P', 'G', 'Q', 'C', 'G is for Grab, R is for Rotate and S is for Scale.', 4),
(1, 'Which key scales (makes bigger or smaller) the selected object?', 'Tab', 'S', 'G', 'X', 'B', 'S is Scale. Move the mouse and click to confirm.', 5),
(1, 'Which shortcut opens the Add menu, where you add a cube, sphere or light?', 'F1', 'Alt+F4', 'Shift+A', 'Ctrl+Q', 'C', 'Shift+A opens the Add menu in the 3D Viewport.', 6),
-- 2 Modeling
(2, 'Which key switches between Object Mode and Edit Mode?', 'Space', 'Delete', 'Enter', 'Tab', 'D', 'Tab toggles Edit Mode, where you can change the points, edges and faces of a model.', 1),
(2, 'A 3D model is made of three things. Which ones?', 'Cats, dogs and birds', 'Vertices, edges and faces', 'Words, lines and pages', 'Pixels, colors and sounds', 'B', 'Vertices are points, edges connect two points and faces fill the space between edges.', 2),
(2, 'Which key extrudes (pulls out) a face to make new geometry?', 'Z', 'M', 'E', 'H', 'C', 'E is Extrude. It pulls the selected face out and creates new sides.', 3),
(2, 'Which tool makes a smaller face inside the selected face?', 'Render (F12)', 'Undo (Ctrl+Z)', 'Save (Ctrl+S)', 'Inset (I)', 'D', 'Inset (I) makes a face inside a face, great for windows and doors.', 4),
(2, 'What does the Subdivision Surface modifier do?', 'Plays a sound', 'Makes the model smoother and rounder', 'Deletes the model', 'Changes the color to red', 'B', 'Subdivision Surface adds more faces and smooths the shape. Ctrl+2 adds it quickly.', 5),
(2, 'Which shortcut undoes your last step?', 'Tab', 'Ctrl+P', 'Shift+A', 'Ctrl+Z', 'D', 'Ctrl+Z undoes, Ctrl+Shift+Z redoes.', 6),
-- 3 Texturing
(3, 'What is a UV map?', 'A type of light', 'A list of keyboard shortcuts', 'The 3D model unfolded flat, so a picture can wrap around it', 'A map of a city', 'C', 'Like unfolding a cardboard box: the flat version shows where the picture goes on the model.', 1),
(3, 'Which key unwraps the model in Edit Mode?', 'R', 'J', 'U', 'K', 'C', 'Select everything with A, then press U to open the Unwrap menu.', 2),
(3, 'What is a texture?', 'A type of camera', 'A keyboard shortcut', 'An animation', 'An image that gives the surface color or detail', 'D', 'Textures are images like wood, stone or fabric that are wrapped onto the model.', 3),
(3, 'Your model turns pink in Texture Paint mode. What does pink mean?', 'A texture is missing', 'The model is finished', 'The model is on fire', 'Everything is perfect', 'A', 'Pink means Blender cannot find a texture. Add one in Texture Slots.', 4),
(3, 'In which mode can you paint colors directly on the model?', 'Texture Paint', 'Outliner', 'Object Mode', 'Render', 'A', 'Texture Paint mode lets you paint on the model like on a real object.', 5),
(3, 'What does Smart UV Project do?', 'Adds a light', 'Unwraps the model automatically', 'Deletes the texture', 'Renders a picture', 'B', 'Smart UV Project cuts and unfolds the model for you, without marking seams.', 6),
-- 4 Shading & Rendering
(4, 'Which key renders the image?', 'Tab', 'F12', 'Esc', 'F1', 'B', 'F12 renders the picture from the camera. Save it with Image > Save As.', 1),
(4, 'What does a material control?', 'The language of Blender', 'How fast Blender runs', 'The size of the window', 'How the surface looks: color, shine, metal or glass', 'D', 'Materials decide the color and the look of the surface.', 2),
(4, 'Which Metallic value makes a material look like metal?', '1', '-5', '0', '100', 'A', 'Metallic 1 is metal, Metallic 0 is not metal (plastic, wood, fabric).', 3),
(4, 'What does a low Roughness value do?', 'Makes the surface invisible', 'Makes the surface shiny', 'Deletes the material', 'Makes the object bigger', 'B', 'Low roughness is shiny like a mirror, high roughness is matte like chalk.', 4),
(4, 'Which light type works like sunlight?', 'Flashlight', 'Spot', 'Candle', 'Sun', 'D', 'The Sun light shines evenly in one direction, just like the real sun.', 5),
(4, 'Which object decides what will be in the final render?', 'The Outliner', 'The camera', 'The Timeline', 'The cube', 'B', 'The render shows what the camera sees. Numpad 0 looks through the camera.', 6),
-- 5 Sculpting
(5, 'Sculpting in Blender is most like working with ...', 'A spreadsheet', 'Digital clay', 'A calculator', 'A paint bucket', 'B', 'In Sculpt Mode you push, pull and smooth the surface like clay.', 1),
(5, 'Which key do you hold to smooth the surface for a moment?', 'Tab', 'Ctrl+Q', 'F12', 'Shift', 'D', 'Holding Shift switches to the Smooth brush while you hold it.', 2),
(5, 'Which key changes the brush size?', 'F', 'G', 'Z', 'P', 'A', 'Press F and move the mouse to make the brush bigger or smaller.', 3),
(5, 'What happens if you hold Ctrl while using the Draw brush?', 'It digs into the surface instead of raising it', 'Blender closes', 'The model turns blue', 'Nothing at all', 'A', 'Ctrl inverts the brush, so it pushes in instead of pulling out.', 4),
(5, 'Which brush is good for building up shapes like cheeks?', 'Scissors', 'Eraser', 'Camera', 'Clay Strips', 'D', 'Clay Strips adds layers of clay, great for building up forms.', 5),
(5, 'Which shortcut runs Voxel Remesh in Sculpt Mode?', 'Ctrl+P', 'Ctrl+R', 'Alt+F4', 'Shift+A', 'B', 'R sets the voxel size, Ctrl+R remeshes so the surface is even again.', 6),
-- 6 Guided Projects
(6, 'Coffee mug: which shape do you start with?', 'A torus', 'A monkey', 'A plane', 'A cylinder', 'D', 'The mug starts as a cylinder. Then you inset and extrude the top to make it hollow.', 1),
(6, 'Coffee mug: what does Ctrl+2 add?', 'A Subdivision Surface modifier, so the mug is smooth', 'A light', 'A second mug', 'A camera', 'A', 'Ctrl+1, 2 or 3 adds Subdivision Surface with that level.', 2),
(6, 'Cute cottage: which panel opens with the N key?', 'The file browser', 'The Render window', 'The Sidebar with Location, Rotation and Scale', 'The Preferences', 'C', 'N opens the Sidebar in the 3D Viewport. In the Item tab you type exact numbers.', 3),
(6, 'Cute cottage: which simple shape is used for the walls?', 'A sphere', 'A monkey', 'A cube', 'A cone', 'C', 'The walls are a scaled cube. The roof is built on top of it.', 4),
(6, 'Snowman: which shortcut copies a ball?', 'Ctrl+Q', 'F12', 'Shift+D', 'Tab', 'C', 'Shift+D duplicates the object and lets you move the copy right away.', 5),
(6, 'Snowman: which shape becomes the carrot nose?', 'A cube', 'A torus', 'A cone', 'A plane', 'C', 'A pointy cone, colored orange, makes a perfect carrot nose.', 6),
-- 7 Course: Low-Poly Character
(7, 'What does "low-poly" mean?', 'A model with few, simple faces', 'A model with no color', 'A model with millions of tiny details', 'A photo of a person', 'A', 'Low-poly models have few faces. They look cute and are easier to build.', 1),
(7, 'In which pose does the character stand with arms straight out to the sides?', 'Running pose', 'Sitting pose', 'Sleeping pose', 'T-pose', 'D', 'The T-pose is the standard pose for characters that will be animated later.', 2),
(7, 'Why do you build only one arm and one leg first?', 'So you can mirror them and both sides are the same', 'Because Blender can only make one arm', 'To make the file smaller', 'By mistake', 'A', 'Build one side and mirror it. Both sides are then exactly the same.', 3),
(7, 'Which shape is good for a round head?', 'A UV sphere', 'A line', 'A text object', 'A plane', 'A', 'A UV sphere is a ball, a perfect start for a head.', 4),
(7, 'What is a torus?', 'A ring shape, like a donut', 'A light', 'A square', 'A camera', 'A', 'A torus looks like a donut. It is used for the collar of the character.', 5),
(7, 'Which shortcut joins several selected parts into one object?', 'F12', 'Shift+D', 'Ctrl+J', 'Ctrl+Z', 'C', 'Ctrl+J joins the selected objects into one.', 6),
-- 8 Animation & Rigging
(8, 'What is a keyframe?', 'A frame you render as a picture', 'A saved value (like position) on one frame; Blender fills in the frames between', 'A key on the keyboard', 'The last frame of the animation', 'B', 'You set keyframes on a few frames and Blender calculates all the frames in between.', 1),
(8, 'Which key inserts a keyframe?', 'K', 'F12', 'I', 'Tab', 'C', 'Press I with the mouse over the 3D Viewport. The fields turn yellow.', 2),
(8, 'Which key plays and stops the animation?', 'Space', 'Enter', 'P', 'Esc', 'A', 'Space plays the animation. Press it again to stop.', 3),
(8, 'In the Graph Editor, how do you make the bounce of a ball sharp at the floor?', 'Delete the keyframe', 'Press V and choose Vector on the bottom keyframe', 'Scale the ball', 'Render it twice', 'B', 'A Vector handle makes a sharp point in the curve, so the ball bounces off the floor quickly.', 4),
(8, 'What is an armature?', 'A metal material', 'A type of light', 'A skeleton of bones that moves and bends a mesh', 'A camera lens', 'C', 'You rotate the bones of the armature and the mesh follows them.', 5),
(8, 'Which option connects a mesh to the bones so it bends smoothly?', 'Ctrl+P, With Automatic Weights', 'Ctrl+J, Join', 'Shift+D, Duplicate', 'Ctrl+P, Object', 'A', 'Automatic Weights decides how much each bone moves each part of the mesh.', 6),
(8, 'Which mode do you use to pose and animate bones?', 'Edit Mode', 'Sculpt Mode', 'Texture Paint', 'Pose Mode (Ctrl+Tab)', 'D', 'Edit Mode changes the skeleton itself. Pose Mode only poses it, like a puppet.', 7);
