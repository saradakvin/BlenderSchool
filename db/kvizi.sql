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
(1, 'Which editor shows a list of every object in the scene?', 'Properties', 'Outliner', 'Timeline', '3D Viewport', 'B', 'The Outliner (top right) lists every object. Click a name to select it, the eye icon hides it.', 1),
(1, 'Which shortcut maximizes the editor under the mouse?', 'Ctrl+Space', 'Shift+A', 'Tab', 'Ctrl+Z', 'A', 'Ctrl+Space maximizes the editor under the mouse. Press it again to go back.', 2),
(1, 'How do you orbit (rotate) the view?', 'Hold Shift and drag with the left mouse button', 'Hold the middle mouse button and drag', 'Right click and drag', 'Scroll the mouse wheel', 'B', 'Middle mouse drag orbits, Shift + middle mouse pans and the wheel zooms.', 3),
(1, 'Which numpad key switches to the Front view?', 'Numpad 7', 'Numpad 3', 'Numpad 1', 'Numpad 0', 'C', 'Numpad 1 is Front, 3 is Right, 7 is Top and 0 looks through the camera.', 4),
(1, 'You select a cube and type G Z 2 Enter. What happens?', 'It rotates 2 degrees around Z', 'It moves 2 m up', 'It gets 2 times taller', 'It is duplicated 2 times', 'B', 'G is move (grab), Z locks the Z axis and 2 is the distance in meters.', 5),
(1, 'Which shortcut opens the Add menu (Mesh, Light, Camera ...)?', 'Shift+D', 'Ctrl+A', 'Shift+A', 'Alt+A', 'C', 'Shift+A adds objects. Shift+D duplicates, Alt+A deselects all and Ctrl+A applies transforms.', 6),
-- 2 Modeling
(2, 'Which key switches between Object Mode and Edit Mode?', 'Tab', 'Esc', '1', 'M', 'A', 'Tab toggles Edit Mode for the selected object.', 1),
(2, 'In Edit Mode you press 3 (top row, not numpad). What can you select now?', 'Vertices', 'Edges', 'Faces', 'Whole objects', 'C', '1 is vertex select, 2 edge select and 3 face select.', 2),
(2, 'What does Alt + click on an edge select?', 'Only that edge', 'The whole edge loop', 'Everything connected to it', 'The shortest path to the last selection', 'B', 'Alt + click selects a ring of edges around the model, called an edge loop. L selects everything connected, Ctrl + click the shortest path.', 3),
(2, 'Which tool makes a smaller copy of a face inside it, with a border around it?', 'Extrude (E)', 'Bevel (Ctrl+B)', 'Inset (I)', 'Loop Cut (Ctrl+R)', 'C', 'Inset makes a face inside a face. Inset + extrude inward gives windows, doors and holes.', 4),
(2, 'Your cube turns into a ball after adding Subdivision Surface. How do you keep the edges sharp?', 'Raise the subdivision level', 'Add support loops close to the edges with Ctrl+R', 'Delete some faces', 'Turn on Clipping in the Mirror modifier', 'B', 'Support loops close to an edge keep it sharp. The closer the loops, the sharper the edge.', 5),
(2, 'Which modifier gives a flat plane a real thickness?', 'Array', 'Solidify', 'Mirror', 'Subdivision Surface', 'B', 'Solidify turns a plane into a wall, a sheet of paper or a leaf with thickness.', 6),
-- 3 Texturing
(3, 'What is a UV map?', 'A list of all materials in the file', 'The model cut open and laid flat, so a 2D image can wrap around it', 'A lighting setup for rendering', 'A modifier that smooths the model', 'B', 'Like a cardboard box that you cut and unfold. U and V are the two axes of the image.', 1),
(3, 'How do you mark the edges where the model will be cut for unwrapping?', 'Ctrl+E → Mark Seam', 'U → Unwrap', 'M → Merge', 'X → Dissolve', 'A', 'Seams are marked with Ctrl+E → Mark Seam and turn red. Then U → Unwrap lays the model flat.', 2),
(3, 'Which unwrap option cuts automatically by angle, so you need no seams?', 'Project From View', 'Cylinder Projection', 'Smart UV Project', 'Follow Active Quads', 'C', 'Smart UV Project is fast and good for hard-surface objects like boxes, furniture and buildings.', 3),
(3, 'In Texture Paint mode your model is pink/purple. What does it mean?', 'The UV map is broken', 'There is no texture to paint on yet', 'The render failed', 'The brush is too strong', 'B', 'Pink means a missing texture. Add one in Texture Slots with + → Base Color.', 4),
(3, 'Which Color Space should a roughness or normal map use?', 'sRGB', 'Non-Color', 'Filmic', 'Display P3', 'B', 'Only color (albedo) maps use sRGB. Roughness, normal and height maps are data, so they use Non-Color.', 5),
(3, 'With Node Wrangler enabled, what does Ctrl+Shift+T on the Principled BSDF do?', 'Connects a whole texture set with the right color spaces', 'Renders the image', 'Creates a new material', 'Opens Texture Paint mode', 'A', 'Principled Texture Setup connects color, roughness, normal and other maps in one step.', 6),
-- 4 Shading & Rendering
(4, 'Which Principled BSDF settings make gold?', 'Metallic 0, Roughness 1', 'Yellow-orange color, Metallic 1, Roughness 0.2', 'Transmission 1, Roughness 0', 'Emission Strength 10', 'B', 'Metals use Metallic 1. A low roughness makes them shiny.', 1),
(4, 'How does a material with Roughness 0 look?', 'Matte, like chalk', 'Satin', 'Mirror-like and glossy', 'Transparent', 'C', '0 is mirror-like, 0.5 satin and 1 matte.', 2),
(4, 'Which light shines in the same direction everywhere, so only its rotation matters?', 'Point', 'Sun', 'Spot', 'Area', 'B', 'The Sun light behaves like sunlight: its position does not matter, only the rotation.', 3),
(4, 'In three-point lighting, which light sits behind the object and draws a bright outline?', 'Key light', 'Fill light', 'Rim light', 'World light', 'C', 'The rim light separates the object from the background. The key is the brightest, the fill softens shadows.', 4),
(4, 'Which key renders the image?', 'F12', 'F11', 'Ctrl+S', 'Numpad 0', 'A', 'F12 renders. F11 shows the last render again. Save it with Image → Save As, nothing is saved automatically.', 5),
(4, 'Which sentence about EEVEE and Cycles is true?', 'EEVEE is slower but physically correct', 'Cycles renders in real time', 'EEVEE is real-time, Cycles uses path tracing and is slower but more realistic', 'They give exactly the same result', 'C', 'EEVEE is great for previews and stylized looks, Cycles for realistic light, reflections and glass.', 6),
-- 5 Sculpting
(5, 'Which brush is best for building up forms like cheeks and muscles?', 'Clay Strips', 'Crease', 'Mask', 'Snake Hook', 'A', 'Clay Strips adds flat layers of clay. Crease makes grooves, Snake Hook pulls long shapes.', 1),
(5, 'Which key do you hold with any brush to smooth for a moment?', 'Ctrl', 'Shift', 'Alt', 'Tab', 'B', 'Holding Shift switches to the Smooth brush temporarily.', 2),
(5, 'What happens when you hold Ctrl while sculpting with the Draw brush?', 'The brush gets bigger', 'The brush is inverted and digs in', 'The surface is smoothed', 'The area is masked', 'B', 'Ctrl inverts the brush, so Draw digs into the surface instead of raising it.', 3),
(5, 'Which keys change the brush radius and strength?', 'F and Shift+F', 'R and Ctrl+R', 'S and Shift+S', 'G and Shift+G', 'A', 'F changes the radius, Shift+F the strength.', 4),
(5, 'In Sculpt Mode you press R to set the voxel size. Which shortcut then remeshes?', 'Ctrl+R', 'Enter', 'F12', 'Shift+R', 'A', 'R sets the Voxel Size, Ctrl+R runs Voxel Remesh.', 5),
(5, 'Which tool lets you sculpt fine details like skin pores while keeping a simple base mesh?', 'Dyntopo', 'Voxel Remesh', 'Multiresolution modifier', 'Smooth brush', 'C', 'Multires keeps the base mesh and stores the details on higher levels.', 6),
-- 6 Guided Projects
(6, 'Coffee mug: after insetting the top face, which command makes the mug hollow?', 'E -1.8 Enter', 'S 0.5 Enter', 'Ctrl+2', 'I 0.15 Enter', 'A', 'A negative extrude pushes the inner face 1.8 m down into the mug.', 1),
(6, 'Coffee mug: what does Ctrl+2 do in Object Mode?', 'Adds a Subdivision Surface modifier with level 2', 'Duplicates the mug', 'Joins two objects', 'Renders the scene', 'A', 'Ctrl+1, 2 or 3 adds Subdivision Surface with that level.', 2),
(6, 'Cute cottage: where do you type the exact Location and Dimensions of a part?', 'Sidebar (N), Item tab', 'Outliner', 'Timeline', 'Preferences', 'A', 'Press N in the 3D Viewport and open the Item tab.', 3),
(6, 'Cute cottage: the walls have Location Z 0.85 and a height of 1.4. Where is their bottom?', 'Z 0', 'Z 0.15', 'Z 0.85', 'Z 1.4', 'B', 'Location is the center, so the bottom is 0.85 − 1.4 / 2 = 0.15.', 4),
(6, 'Snowman: which shortcut copies the bottom ball to make the middle ball?', 'Shift+D', 'Ctrl+C', 'Shift+A', 'Ctrl+J', 'A', 'Shift+D duplicates and starts moving the copy. Ctrl+J would join objects.', 5),
(6, 'Snowman: which object becomes the carrot nose?', 'A Cone with Radius 2 = 0', 'A Torus', 'A Cube', 'A Plane with Solidify', 'A', 'A cone with a pointed tip (Radius 2 = 0), rotated 90° on X so it points forward.', 6),
-- 7 Course: Low-Poly Character
(7, 'What does "low-poly" mean?', 'Few, big flat faces with a stylized look', 'A very detailed realistic model', 'A model without materials', 'A model made only by sculpting', 'A', 'Low-poly models have few faces. They look cute and are much easier to build.', 1),
(7, 'What does the Major Radius of a torus set?', 'How thick the tube is', 'The size of the ring', 'The number of segments', 'The height of the torus', 'B', 'Major Radius is the size of the ring, Minor Radius the thickness of the tube.', 2),
(7, 'The collar is a torus with Major Radius 0.85 and Minor Radius 0.4. How big is the hole?', 'Radius 0.45', 'Radius 1.25', 'Radius 0.85', 'Radius 0.4', 'A', '0.85 − 0.4 = 0.45, just right for the neck. 0.85 + 0.4 = 1.25 is the outer edge.', 3),
(7, 'The character stands with arms straight out. What is this pose called?', 'A-pose', 'T-pose', 'Rest pose', 'Action pose', 'B', 'The T-pose is the standard pose for characters that will be rigged and animated later.', 4),
(7, 'What is the fast way to give many parts the same material?', 'Select them, Shift+click a part with the material last, Ctrl+L → Link Materials', 'Ctrl+J', 'Ctrl+A → Scale', 'Shift+S → Cursor to Selected', 'A', 'The active (last selected) object passes its material to all selected parts.', 5),
(7, 'Why do you build only her right leg and arm first?', 'To save memory', 'So you can mirror them and both sides are exactly the same', 'Blender cannot model the left side', 'To make the render faster', 'B', 'Build one side, then mirror it around the 3D cursor at the world origin.', 6);
