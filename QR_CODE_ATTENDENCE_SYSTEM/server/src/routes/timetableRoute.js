const router = require('express').Router();

const timetable = require('../controller/timetableController')

router.get('/', timetable.getalltimetable );
router.post('/', timetable.addTimetable );
router.get('/filter/:program_id/:class_year/:class_level/', timetable.CrFiltertimetable );


// client url=const url = `/timetable/filter/${courseId}?day=${day}&date=${date}`;


module.exports = router