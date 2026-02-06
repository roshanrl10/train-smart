const mongoose = require('mongoose');
const User = require('../models/User');
const bcrypt = require('bcryptjs');
require('dotenv').config();

const seedAdmin = async () => {
    try {
        const adminEmail = 'admin@trainsmart.com';
        const existingAdmin = await User.findOne({ email: adminEmail });

        if (!existingAdmin) {
            const salt = await bcrypt.genSalt(10);
            const hashedPassword = await bcrypt.hash('admin123', salt);

            const admin = new User({
                name: 'Super Admin',
                email: adminEmail,
                password: hashedPassword, // Manually hashing to avoid pre-save hook double hash if utilizing raw update, but here we use new User so pre-save might trigger.
                // Actually, if I use `new User` and `save`, the pre-save hook will run.
                // Let's pass the raw password and let the model handle it, OR disable the hook logic if hashed.
                // In User.js: if (!this.isModified('password')) return next();
                // So if I pass 'admin123' it will be hashed.
                role: 'admin',
            });

            // Wait, if I pass 'admin123', the pre-save hook will hash it.
            // So I should pass the plain text password.
            admin.password = 'admin123';

            await admin.save();
            console.log('✅ Default Admin Created: admin@trainsmart.com / admin123');
        } else {
            console.log('ℹ️ Admin account already exists.');
        }
    } catch (err) {
        console.error('❌ Error seeding admin:', err);
    }
};

module.exports = seedAdmin;
