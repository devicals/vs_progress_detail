var _pg_bar_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Progress Bar",
    description: "Displays a song progress bar along the bottom or top edge of the screen.",
    type: 0,
    values: [
        "Disabled",
        "Bottom",
        "Top"
    ],
    default_value: 1,
    key: "progress_bar"
});

var _pg_comp_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Song Complete %",
    description: "Shows the percentage of the song completed.",
    type: 0,
    values: [
        "Disabled",
        "Enabled"
    ],
    default_value: 1,
    key: "progress_complete_pct"
});

var _pg_incomp_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Song Incomplete %",
    description: "Shows the percentage of the song remaining.",
    type: 0,
    values: [
        "Disabled",
        "Enabled"
    ],
    default_value: 0,
    key: "progress_incomplete_pct"
});

var _pg_played_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Notes Played / Total",
    description: "Shows how many notes have been played out of the chart total.",
    type: 0,
    values: [
        "Disabled",
        "Enabled"
    ],
    default_value: 0,
    key: "progress_notes_played"
});

var _pg_left_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Notes Left",
    description: "Shows how many notes remain in the song.",
    type: 0,
    values: [
        "Disabled",
        "Enabled"
    ],
    default_value: 0,
    key: "progress_notes_left"
});

var _pg_side_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Display Side",
    get_description: function()
    {
        var _side = variable_global_exists("op_progress_side") ? global.op_progress_side : 1;
        var _occ = (variable_global_exists("op_pacemaker") && global.op_pacemaker) || (variable_global_exists("op_judgement_counter") && global.op_judgement_counter);
        if (_side == 0 && _occ)
            return "WARNING: Score Pace or Judgement Counter occupies the Left side; rendering on Right side instead.";
        return "Choose which side of the screen shows the progress text displays.";
    },
    type: 0,
    values: [
        "Left",
        "Right"
    ],
    default_value: 1,
    key: "progress_side"
});

var _pg_warn_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "! Left Side Occupied",
    description: "Score Pace or Judgement Counter is enabled on the Left side, so Progress renders on the Right side instead.",
    type: -1,
    read_value: function() { return 0; },
    to_string: function(arg0) { return "Using Right Side"; },
    draw_value: function(arg0, arg1, arg2)
    {
        draw_set_halign(fa_center);
        draw_set_color(c_yellow);
        draw_text_o(arg0, arg1, "Using Right Side");
        draw_set_color(c_white);
    }
});

global._pg_warn_idx = _pg_warn_idx;
global._pg_cat_idx = array_length(global.options_categories);

array_push(global.options_categories, {
    title: "Progress",
    options: [_pg_bar_idx, _pg_comp_idx, _pg_incomp_idx, _pg_played_idx, _pg_left_idx, _pg_side_idx]
});

for (var i = 0; i < array_length(global.system_options); i++)