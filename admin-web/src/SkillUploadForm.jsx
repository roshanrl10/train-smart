import React, { useState } from 'react';
import { useForm, useFieldArray } from 'react-hook-form';
import axios from 'axios';
import { ToastContainer, toast } from 'react-toastify';
import 'react-toastify/dist/ReactToastify.css';

const SkillUploadForm = () => {
    const { register, control, handleSubmit, reset } = useForm({
        defaultValues: {
            steps: [{ instruction: '', image: null }]
        }
    });

    const { fields, append, remove } = useFieldArray({
        control,
        name: "steps"
    });

    const [isLoading, setIsLoading] = useState(false);

    const onSubmit = async (data) => {
        setIsLoading(true);
        try {
            const formData = new FormData();
            formData.append('name', data.name);
            formData.append('category', data.category);
            formData.append('difficulty', data.difficulty);
            formData.append('description', data.description);
            formData.append('level', data.level);

            // Main Video/Thumbnail (simulated as single file or urls for now)
            // For simplicity, we stick to the required structure. 
            // If user picks file, we append it.
            if (data.video && data.video[0]) {
                formData.append('video', data.video[0]);
            }
            if (data.thumbnail && data.thumbnail[0]) {
                formData.append('thumbnail', data.thumbnail[0]);
            }

            // Handle Steps
            // Backend expects steps array, but file upload needs trickery.
            // We can append steps as JSON string OR handle mulitple arrays.
            // Easiest is to append 'steps[0][description]', 'steps[0][image]' etc.

            data.steps.forEach((step, index) => {
                formData.append(`steps[${index}][step_number]`, index + 1);
                formData.append(`steps[${index}][description]`, step.instruction);
                if (step.image && step.image[0]) {
                    // We need to match backend expectation. 
                    // If backend uses upload.fields or array, we need to be careful.
                    // Current backend implementation (admin.js) for POST /skills handles 'video' and 'thumbnail' but NOT step images yet.
                    // We need to UPDATE BACKEND to handle dynamic step images.
                    // For now, let's just send text to verify form works.
                    formData.append(`steps[${index}][image]`, step.image[0]);
                }
            });

            // IMPORTANT: The backend currently ignores step images in the /skills endpoint I wrote earlier.
            // I need to update admin.js to handle this recursive file structure.

            const response = await axios.post('http://localhost:3000/api/admin/skills', formData, {
                headers: { 'Content-Type': 'multipart/form-data' }
            });

            toast.success('Skill Uploaded Successfully!');
            reset();

        } catch (error) {
            console.error(error);
            toast.error('Upload Failed: ' + (error.response?.data?.message || error.message));
        } finally {
            setIsLoading(false);
        }
    };

    return (
        <div className="min-h-screen bg-gray-100 p-8 flex justify-center">
            <div className="bg-white p-8 rounded-xl shadow-lg w-full max-w-3xl">
                <h1 className="text-3xl font-bold mb-6 text-gray-800">Upload New Skill</h1>

                <form onSubmit={handleSubmit(onSubmit)} className="space-y-6">
                    {/* General Info */}
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label className="block text-sm font-medium text-gray-700">Skill Name</label>
                            <input {...register('name', { required: true })} className="mt-1 block w-full border border-gray-300 rounded-md p-2 shadow-sm focus:ring-blue-500 focus:border-blue-500" />
                        </div>

                        <div>
                            <label className="block text-sm font-medium text-gray-700">Category</label>
                            <select {...register('category')} className="mt-1 block w-full border border-gray-300 rounded-md p-2 shadow-sm">
                                {['Ball Control', 'Dribbling', 'Passing', 'Finishing', 'Defending', 'Goalkeeping'].map(c => <option key={c} value={c}>{c}</option>)}
                            </select>
                        </div>

                        <div>
                            <label className="block text-sm font-medium text-gray-700">Level</label>
                            <select {...register('level')} className="mt-1 block w-full border border-gray-300 rounded-md p-2 shadow-sm">
                                {['Foundation', 'Atomic', 'Compound', 'Game Context'].map(l => <option key={l} value={l}>{l}</option>)}
                            </select>
                        </div>

                        <div>
                            <label className="block text-sm font-medium text-gray-700">Difficulty</label>
                            <select {...register('difficulty')} className="mt-1 block w-full border border-gray-300 rounded-md p-2 shadow-sm">
                                {['Beginner', 'Intermediate', 'Advanced'].map(d => <option key={d} value={d}>{d}</option>)}
                            </select>
                        </div>
                    </div>

                    <div>
                        <label className="block text-sm font-medium text-gray-700">Description</label>
                        <textarea {...register('description', { required: true })} rows={3} className="mt-1 block w-full border border-gray-300 rounded-md p-2 shadow-sm" />
                    </div>

                    <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label className="block text-sm font-medium text-gray-700">Main Video</label>
                            <input type="file" {...register('video')} className="mt-1 block w-full" accept="video/*" />
                        </div>
                        <div>
                            <label className="block text-sm font-medium text-gray-700">Thumbnail</label>
                            <input type="file" {...register('thumbnail')} className="mt-1 block w-full" accept="image/*" />
                        </div>
                    </div>

                    <hr className="my-6 border-gray-200" />

                    {/* Steps */}
                    <div>
                        <h2 className="text-xl font-semibold mb-4 text-gray-800">Training Steps</h2>
                        <div className="space-y-4">
                            {fields.map((field, index) => (
                                <div key={field.id} className="flex gap-4 items-start bg-gray-50 p-4 rounded-lg border border-gray-200">
                                    <span className="font-bold text-gray-500 mt-2">Step {index + 1}</span>
                                    <div className="flex-1 space-y-3">
                                        <input
                                            {...register(`steps.${index}.instruction`)}
                                            placeholder="Instruction (e.g., Bend your knees)"
                                            className="block w-full border border-gray-300 rounded-md p-2"
                                        />
                                        <input
                                            type="file"
                                            {...register(`steps.${index}.image`)}
                                            accept="image/*"
                                            className="block w-full text-sm"
                                        />
                                    </div>
                                    {index > 0 && (
                                        <button type="button" onClick={() => remove(index)} className="text-red-500 hover:text-red-700">
                                            Remove
                                        </button>
                                    )}
                                </div>
                            ))}
                        </div>
                        <button
                            type="button"
                            onClick={() => append({ instruction: '', image: null })}
                            className="mt-4 px-4 py-2 bg-gray-200 text-gray-700 rounded-md hover:bg-gray-300 transition"
                        >
                            + Add Another Step
                        </button>
                    </div>

                    <div className="pt-6">
                        <button
                            type="submit"
                            disabled={isLoading}
                            className={`w-full py-3 px-4 border border-transparent rounded-md shadow-sm text-white font-bold bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 ${isLoading ? 'opacity-50 cursor-not-allowed' : ''}`}
                        >
                            {isLoading ? 'Uploading...' : 'Upload Skill'}
                        </button>
                    </div>
                </form>
                <ToastContainer />
            </div>
        </div>
    );
};

export default SkillUploadForm;
