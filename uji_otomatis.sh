cd /home/claude/Lab10Web
B=http://127.0.0.1:8000; J=/tmp/j; rm -f $J
c(){ curl -s -b $J -c $J "$@"; }
tok(){ c $B/index.php | grep -o 'name="csrf" value="[^"]*' | head -1 | sed 's/.*value="//'; }
api(){ c "$B/api/artikel-list.php?$1" | python3 -c 'import sys,json;d=json.load(sys.stdin);p=d["pagination"];print("total",p["total"],"hal",p["current_page"],"/",p["total_pages"],"baris",len(d["data"]))'; }
echo "TC03 $(c -o /dev/null -w '%{http_code}' $B/api/artikel-list.php)"
T=$(tok); echo "TC02 $(c -d csrf=$T -d aksi=login -d username=admin -d password=salah $B/index.php | grep -o 'Username atau password salah.')"
echo "TC01 $(c -o /dev/null -w '%{http_code}' -d csrf=$T -d aksi=login -d username=admin -d password=admin123 $B/index.php)"
T=$(tok)
echo "TC05 $(c -d csrf=$T -d aksi=simpan -d judul= -d isi= $B/index.php | grep -o 'Judul dan isi wajib diisi.') $(api q=)"
c -d csrf=$T -d aksi=simpan -d judul=UjiBaru -d isi=abc $B/index.php; echo "TC06 $(api q=UjiBaru)"
ID=$(c "$B/api/artikel-list.php?q=UjiBaru" | python3 -c 'import sys,json;print(json.load(sys.stdin)["data"][0]["id"])')
c -d csrf=$T -d aksi=simpan -d id=$ID -d judul=UjiUbah -d isi=abc $B/index.php; echo "TC07 $(api q=UjiUbah)"
c -d csrf=$T -d aksi=hapus -d id=$ID $B/index.php; echo "TC08 $(api q=UjiUbah)"
echo "TC09 $(c -o /dev/null -w '%{http_code} %{content_type}' $B/api/artikel-list.php)"
echo "TC10 $(api 'page=abc')"
for q in page=1 page=2 page=999 q=contoh+1 q=zzzz q=%25 q=_ "q=%27+OR+1=1"; do echo "$q: $(api "$q")"; done
echo "BYTES $(c "$B/api/artikel-list.php" | wc -c)"
c -d csrf=$T -d aksi=logout $B/index.php; echo "TC04 $(c -o /dev/null -w '%{http_code}' $B/api/artikel-list.php)"
