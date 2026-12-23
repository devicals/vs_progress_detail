var _pg_bar = variable_global_exists("op_progress_bar") ? global.op_progress_bar : 1;
var _pg_show_comp = variable_global_exists("op_progress_complete_pct") ? (global.op_progress_complete_pct == 1) : true;
var _pg_show_incomp = variable_global_exists("op_progress_incomplete_pct") ? (global.op_progress_incomplete_pct == 1) : false;
var _pg_show_played = variable_global_exists("op_progress_notes_played") ? (global.op_progress_notes_played == 1) : false;
var _pg_show_left = variable_global_exists("op_progress_notes_left") ? (global.op_progress_notes_left == 1) : false;

if (_pg_bar > 0 || _pg_show_comp || _pg_show_incomp || _pg_show_played || _pg_show_left)
{
    var _pg_tail = (array_length(timings) > 4) ? timings[4] : 200;
    var _pg_len_ms = max(1, lastnotems + _pg_tail, 1000 * audio_sound_length(global.loadaudio));
    var _pg_ratio = clamp(currentms / _pg_len_ms, 0, 1);

    if (_pg_bar > 0)
    {
        var _pg_y0 = (_pg_bar == 2) ? 0 : 177;
        var _pg_y1 = (_pg_bar == 2) ? 2 : 179;
        var _pg_fy0 = (_pg_bar == 2) ? 0 : 178;
        var _pg_fy1 = (_pg_bar == 2) ? 1 : 179;
        var _pg_w = round(318 * _pg_ratio);

        draw_set_alpha(0.75 * mod_uialpha);
        draw_set_color(c_black);
        draw_rectangle(0, _pg_y0, 319, _pg_y1, false);

        draw_set_alpha(0.45 * mod_uialpha);
        draw_set_color(#221830);
        draw_rectangle(1, _pg_fy0, 318, _pg_fy1, false);

        if (_pg_w > 0)
        {
            var _pg_col_end = merge_color(#FF006E, #1F1FFF, _pg_ratio);
            draw_set_alpha(mod_uialpha);
            draw_rectangle_color(1, _pg_fy0, 1 + _pg_w, _pg_fy1, #FF006E, _pg_col_end, _pg_col_end, #FF006E, false);
            draw_set_color(c_white);
            draw_rectangle(1 + _pg_w, _pg_y0, min(318, 1 + _pg_w), _pg_y1, false);
        }
        else
        {
            draw_set_alpha(mod_uialpha);
            draw_set_color(c_white);
            draw_rectangle(1, _pg_y0, 1, _pg_y1, false);
        }
    }

    if (_pg_show_comp || _pg_show_incomp || _pg_show_played || _pg_show_left)
    {
        var _pg_side = variable_global_exists("op_progress_side") ? global.op_progress_side : 1;
        var _pg_left_occ = (variable_global_exists("op_pacemaker") && global.op_pacemaker) || (variable_global_exists("op_judgement_counter") && global.op_judgement_counter);
        var _pg_use_right = (_pg_side == 1) || _pg_left_occ;

        var _pg_xl = 5;
        var _pg_xr = 92;
        if (_pg_use_right)
        {
            if (instance_exists(o_challengegauge))
            {
                _pg_xl = 240;
                _pg_xr = 315;
            }
            else
            {
                _pg_xl = 216;
                _pg_xr = 307;
            }
        }
        var _pg_count = (_pg_show_comp ? 1 : 0) + (_pg_show_incomp ? 1 : 0) + (_pg_show_played ? 1 : 0) + (_pg_show_left ? 1 : 0);
        var _pg_ty = 155 - ((_pg_count - 1) * 9);

        var _pg_pct10 = round(_pg_ratio * 1000) / 10;
        var _pg_played = clamp(global.count_acrit + global.count_crit + global.count_great + global.count_good + global.count_miss, 0, global.notecount);

        draw_set_font(global.default_font);
        draw_set_alpha(mod_uialpha);
        draw_set_color(c_white);

        if (_pg_show_comp)
        {
            draw_set_halign(fa_left);
            draw_text_o(_pg_xl, _pg_ty, "DONE");
            draw_set_halign(fa_right);
            draw_text_o(_pg_xr, _pg_ty, string_format(_pg_pct10, 1, 1) + "%");
            _pg_ty += 9;
        }

        if (_pg_show_incomp)
        {
            draw_set_halign(fa_left);
            draw_text_o(_pg_xl, _pg_ty, "REM");
            draw_set_halign(fa_right);
            draw_text_o(_pg_xr, _pg_ty, string_format(max(0, 100 - _pg_pct10), 1, 1) + "%");
            _pg_ty += 9;
        }

        if (_pg_show_played)
        {
            draw_set_halign(fa_left);
            draw_text_o(_pg_xl, _pg_ty, "NOTES");
            draw_set_halign(fa_right);
            draw_text_o(_pg_xr, _pg_ty, string(_pg_played) + "/" + string(global.notecount));
            _pg_ty += 9;
        }

        if (_pg_show_left)
        {
            draw_set_halign(fa_left);
            draw_text_o(_pg_xl, _pg_ty, "LEFT");
            draw_set_halign(fa_right);
            draw_text_o(_pg_xr, _pg_ty, string(max(0, global.notecount - _pg_played)));
        }
    }

    draw_set_alpha(mod_uialpha);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_font(global.default_font);
}

if (variable_instance_exists(self, "mod_en_evildawn_hpbar_alpha"))