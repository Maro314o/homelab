"""Pass only mapped values to Podman, without persistent secret files or argv."""
import os, socket, sys
from pathlib import Path
name = sys.argv[1]
fields = Path('quadlet', 'env', name+'.map').read_text().splitlines()
values = []
for field in fields:
    key, source = field.split('=')
    value = os.environ[source]
    if not value or '\n' in value:
        raise ValueError(source)
    values.append(key+'='+value+'\n')
pipe = Path(os.environ['XDG_RUNTIME_DIR'], 'lab-'+name+'.fifo')
pipe.unlink(missing_ok=True)
os.mkfifo(pipe, 0o600)
with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as sock:
    sock.sendto(b'READY=1', os.environ['NOTIFY_SOCKET'])
with pipe.open('w') as stream:
    stream.writelines(values)
pipe.unlink()
