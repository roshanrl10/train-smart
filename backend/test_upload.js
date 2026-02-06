const axios = require('axios');
const FormData = require('form-data');
const fs = require('fs');

async function run() {
    try {
        const form = new FormData();
        form.append('name', 'Test Skill');
        form.append('category', 'Dribbling');
        form.append('difficulty', 'Beginner');
        form.append('description', 'Test Description');
        form.append('level', 'Atomic');

        // Steps
        form.append('steps[0][step_number]', 1);
        form.append('steps[0][description]', 'Step 1 Instruction');
        // form.append('steps[0][image]', fs.createReadStream('someimage.png')); // Optional

        // Main files - using dummy buffers
        form.append('video', Buffer.from('dummy video'), 'video.mp4');
        form.append('thumbnail', Buffer.from('dummy image'), 'thumb.png');

        const headers = form.getHeaders();

        console.log("Sending request...");
        const response = await axios.post('http://localhost:3000/api/admin/skills', form, {
            headers: headers
        });

        console.log("Success:", response.data);
    } catch (error) {
        console.error("Error:", error.response ? error.response.data : error.message);
    }
}

run();
