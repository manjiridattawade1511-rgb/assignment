const mysql = require('mysql2/promise')
const dotenv = require('dotenv')
dotenv.config()

const db = mysql.createPool({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_APPDB,
    connectionLimit: 10,
    waitForConnections: true
})

/*
========================= USERS TABLE FUNCTIONS ===========================
*/

async function getAllUsers() {
    try {
        const [rows] = await db.execute("SELECT * FROM users")
        return rows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function getUserById(user_id) {
    try {
        const sql = "SELECT * FROM users WHERE user_id = ?"
        const [rows] = await db.execute(sql, [user_id])
        return rows[0] || null
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function getUserByEmail(email) {
    try {
        const sql = "SELECT * FROM users WHERE email = ?"
        const [rows] = await db.execute(sql, [email])
        return rows[0] || null
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function createUser(name, email, password, phone, designation, role) {
    try {
        const sql = `INSERT INTO users (name, email, password, phone, designation, role) VALUES (?, ?, ?, ?, ?, ?)`

        const [result] = await db.execute(sql, [name, email, password, phone, designation, role])

        return result.insertId
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function updateUser(user_id, name, phone, designation) {
    try {
        const sql = `UPDATE users SET name = ?, phone = ?, designation = ? WHERE user_id = ?`

        const [result] = await db.execute(sql, [name, phone, designation, user_id])

        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function updateUserStatus(user_id, status) {
    try {
        const sql = "UPDATE users SET status = ? WHERE user_id = ?"
        const [result] = await db.execute(sql, [status, user_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function deleteUser(user_id) {
    try {
        const sql = "DELETE FROM users WHERE user_id = ?"
        const [result] = await db.execute(sql, [user_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function users_main() {
    try {
                /*
        ========================================= OUTPUT OF USERS TABLE======================
        */

        const users = await getAllUsers()
        console.log("ALL USERS")
        console.log(users)

        console.log("--------------------------------------------------")

        const user_id = 1
        const user = await getUserById(user_id)
        console.log("USER BY ID")
        console.log(user)

        console.log("--------------------------------------------------")

        const email = 'msd.07@gmail.com'
        const email_user = await getUserByEmail(email)

        if (email_user != null)
            console.log("Found", email_user)
        else
            console.log("User Not Found")

        console.log("--------------------------------------------------")


        const new_user_id = await createUser(
            'Radha Patil',
            'radha.patil@gmail.com',
            'radha@123',
            '9876543210',
            'Trainer',
            'Staff'
        )
        console.log("New User ID:", new_user_id)

        const update_count = await updateUser(
            1,
            'Rahul Mane',
            '9876543210',
            'Coordinator'
        )
        console.log("User Updated:", update_count)

        const status_count = await updateUserStatus(1, 'Inactive')
        console.log("Status Updated:", status_count)

        const delete_count = await deleteUser(1)
        console.log("User Deleted:", delete_count)
        
    }
    catch (err) {
        console.log("ERROR...", err)
        return null
    }
    finally {
        await db.end()
    }
}

users_main();

/*
========================= COURSES TABLE FUNCTIONS  ===========================
*/

async function getAllCourses() {
    try {
        const [rows] = await db.execute("SELECT * FROM courses")
        return rows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function getCourseById(course_id) {
    try {
        const sql = "SELECT * FROM courses WHERE course_id = ?"
        const [rows] = await db.execute(sql, [course_id])
        return rows[0] || null
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function createCourse(course_name, description, start_date, end_date, total_planned_hours) {
    try {
        const sql = `INSERT INTO courses (course_name, description, start_date, end_date, total_planned_hours) VALUES (?, ?, ?, ?, ?)`

        const [result] = await db.execute(sql, [
            course_name,
            description,
            start_date,
            end_date,
            total_planned_hours
        ])

        return result.insertId
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function updateCourse(course_id, course_name, description, start_date, end_date, total_planned_hours) {
    try {
        const sql = `UPDATE courses SET course_name = ?, description = ?, start_date = ?, end_date = ?, total_planned_hours = ? WHERE course_id = ?`

        const [result] = await db.execute(sql, [
            course_name,
            description,
            start_date,
            end_date,
            total_planned_hours,
            course_id
        ])

        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function updateCourseStatus(course_id, status) {
    try {
        const sql = "UPDATE courses SET status = ? WHERE course_id = ?"
        const [result] = await db.execute(sql, [status, course_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function deleteCourse(course_id) {
    try {
        const sql = "DELETE FROM courses WHERE course_id = ?"
        const [result] = await db.execute(sql, [course_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function courses_main() {
    try {

        const courses = await getAllCourses()
        console.log("ALL COURSES")
        console.log(courses)

        console.log("--------------------------------------------------")

        const course_id = 1
        const course = await getCourseById(course_id)
        console.log("COURSE BY ID")
        console.log(course)

        console.log("--------------------------------------------------")


        const new_course_id = await createCourse(
            'MERN Stack Development',
            'Full Stack Web Development Course',
            '2026-12-23',
            '2027-03-23',
            120
        )
        console.log("New Course ID:", new_course_id)

        const update_count = await updateCourse(
            1,
            'Machine Learning',
            'Learn Algorithms',
            '2026-12-23',
            '2027-04-23',
            150
        )
        console.log("Course Updated:", update_count)

        const status_count = await updateCourseStatus(1, 'ONGOING')
        console.log("Status Updated:", status_count)

        const delete_count = await deleteCourse(1)
        console.log("Course Deleted:", delete_count)
        
    }
    catch (err) {
        console.log("ERROR...", err)
    }
    finally {
        await db.end()
    }
}

courses_main();


/*
========================= MODULES TABLE FUNCTIONS  ===========================
*/

async function getAllModules() {
    try {
        const [rows] = await db.execute("SELECT * FROM modules")
        return rows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function getModuleById(module_id) {
    try {
        const sql = "SELECT * FROM modules WHERE module_id = ?"
        const [rows] = await db.execute(sql, [module_id])
        return rows[0] || null
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function getModulesByCourse(course_id) {
    try {
        const sql = "SELECT * FROM modules WHERE course_id = ?"
        const [rows] = await db.execute(sql, [course_id])
        return rows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function createModule(course_id, module_name, description, planned_hours) {
    try {
        const sql = `INSERT INTO modules (course_id, module_name, description, planned_hours) VALUES (?, ?, ?, ?)`

        const [result] = await db.execute(sql, [
            course_id,
            module_name,
            description,
            planned_hours
        ])

        return result.insertId
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function updateModule(module_id, module_name, description, planned_hours) {
    try {
        const sql = `UPDATE modules SET module_name = ?, description = ?, planned_hours = ? WHERE module_id = ?`

        const [result] = await db.execute(sql, [
            module_name,
            description,
            planned_hours,
            module_id
        ])

        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}


async function updateModuleStatus(module_id, status) {
    try {
        const sql = "UPDATE modules SET status = ? WHERE module_id = ?"
        const [result] = await db.execute(sql, [status, module_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function deleteModule(module_id) {
    try {
        const sql = "DELETE FROM modules WHERE module_id = ?"
        const [result] = await db.execute(sql, [module_id])
        return result.affectedRows
    }
    catch (err) {
        console.log("ERROR...", err)
    }
}

async function module_main() {
    try {
        const modules = await getAllModules()
        console.log("ALL MODULES")
        console.log(modules)

        console.log("--------------------------------------------------")

        const module_id = 1
        const module = await getModuleById(module_id)
        console.log("MODULE BY ID")
        console.log(module)

        console.log("--------------------------------------------------")

        const course_id = 1
        const course_modules = await getModulesByCourse(course_id)
        console.log("MODULES BY COURSE")
        console.log(course_modules)

        console.log("--------------------------------------------------")

 
        const new_module_id = await createModule(
            1,
            'Introduction to React',
            'React fundamentals and components',
            15
        )
        console.log("New Module ID:", new_module_id)

        const update_count = await updateModule(
            1,
            'Updated React Module',
            'Updated React Description',
            20
        )
        console.log("Module Updated:", update_count)

        const status_count = await updateModuleStatus(1, 'COMPLETED')
        console.log("Status Updated:", status_count)

        const delete_count = await deleteModule(1)
        console.log("Module Deleted:", delete_count)
        
    }
    catch (err) {
        console.log("ERROR...", err)
    }
    finally {
        await db.end()
    }
}

module_main();