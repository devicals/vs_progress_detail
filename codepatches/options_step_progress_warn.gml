if (variable_global_exists("_pg_cat_idx") && variable_global_exists("_pg_warn_idx"))
{
    var _pg_side = variable_global_exists("op_progress_side") ? global.op_progress_side : 1;
    var _pg_occ = (variable_global_exists("op_pacemaker") && global.op_pacemaker) || (variable_global_exists("op_judgement_counter") && global.op_judgement_counter);
    var _pg_want_warn = (_pg_side == 0) && _pg_occ;
    var _pg_opts = global.options_categories[global._pg_cat_idx].options;
    var _pg_has_warn = array_contains(_pg_opts, global._pg_warn_idx);

    if (_pg_want_warn && !_pg_has_warn)
    {
        array_push(_pg_opts, global._pg_warn_idx);
    }
    else if (!_pg_want_warn && _pg_has_warn)
    {
        var _pg_new_opts = [];
        for (var _pg_k = 0; _pg_k < array_length(_pg_opts); _pg_k++)
        {
            if (_pg_opts[_pg_k] != global._pg_warn_idx)
                array_push(_pg_new_opts, _pg_opts[_pg_k]);
        }
        global.options_categories[global._pg_cat_idx].options = _pg_new_opts;
        if (tab == global._pg_cat_idx && cursor_pos >= array_length(_pg_new_opts))
        {
            cursor_pos = max(0, array_length(_pg_new_opts) - 1);
            TweenFire(self, EaseOutQuint, 0, 0, 0, 40, "base_y", base_y, 38 - (cursor_pos * 23));
        }
    }
}
sel_option = global.system_options[global.options_categories[tab].options[cursor_pos]];