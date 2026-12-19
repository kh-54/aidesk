"""Fail closed on incorrect distribution settings, sponsorship controls or unsafe defaults."""
import configparser
from pathlib import Path
import json,re
root=Path(__file__).resolve().parents[1]
desktop=root/'apps/desktop'
src=desktop/'src'
cfg=configparser.ConfigParser()
cfg.read(root/'distribution/windows/config.ini')
values=cfg['Settings']
assert values.getboolean('enable_self_hosted')
assert values['signal_server_host']=='desk.16888.work' and values.getint('signal_server_port')==443
assert not any(re.search('password|secret|token|device_id',k) for k in values)
assert json.loads(values['saved_signal_servers'])['servers'][0]['host']==values['signal_server_host']
header=(src/'config_center/config_center.h').read_text()
for text in ['signal_server_host_ = "desk.16888.work"', 'signal_server_port_ = 443;', 'enable_self_hosted_ = true;']:
    assert text in header
slint='\n'.join(p.read_text() for p in (src/'gui/ui').glob('*.slint'))
assert 'window-title: root.gallery-mode ? "aidesk "' in slint
assert not re.search(r'(?i)Sponsor|HuaLongAI|ZhenAPI|ko-fi|afdian',slint)
app=(src/'gui/application/gui_application.cpp').read_text()
assert 'github.com/sponsors' not in app and 'on_open_afdian' not in app
assert 'set_release_welcome_pending(false)' in app
assert 'PathManager>("aidesk")' in app
for arch in ('arm64','x64'):
    s=(desktop/f'scripts/macos/pkg_{arch}.sh').read_text()
    assert 'APP_NAME_UPPER="aidesk"' in s and 'work.16888.desk.aidesk' in s
assert 'data' in (root/'distribution/windows/setup.nsi').read_text()
print('aidesk branding, sponsor removal and server defaults verified')
