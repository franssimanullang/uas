program PasswordChecker;
uses crt;
const max= 3;
type tpassword = record
teks   : string;
skor   : integer;
level  : string;
end;
var pass: array[1..max] of tpassword;
i: integer;
//Function cek apakah ada angka
function adaangka(s:string): boolean;
var j: integer;
begin
	adaangka:= false;
	for j:= 1 to length(s) do if s[j] in ['0'..'9'] then adaangka:= true;
end;
//Function hitung skor password
function hitungskor(s: string): integer;
begin 
	hitungskor := length(s);
	if adaangka(s) then hitungskor:= hitungskor + 5;
end;
//Procedure tentukan level keamanan
procedure tentukanlevel(var p: tpassword);
begin
	if p.skor >= 12 then p.level := 'Kuat'
	else if p.skor >= 8 then p.level := 'Sedang'
	else p.level := 'Lemah';
end;
//Procedure input password
procedure inputpassword;
begin
	for i := 1 to max do
	begin
		write('Masukkan password ke-', i, ': ');readln(pass[i].teks);
		pass[i].skor := HitungSkor(pass[i].teks);
		TentukanLevel(pass[i]);
	end;
end;
//Procedure tampilkan hasil
procedure tampilhasil;
begin
	writeln;
	for i := 1 to max do
	begin
		writeln('Password ke-', i);
		writeln('Panjang : ', length(pass[i].teks));
		writeln('Skor    : ', pass[i].skor);
		write('Level   : ');
		case pass[i].level of
		'Kuat'  : writeln('Keamanan Tinggi');
		'Sedang': writeln('Keamanan Menengah');
		'Lemah' : writeln('Keamanan Rendah');
        end;
	    writeln('----------------------');
    end;
end;

begin
	clrscr;
	InputPassword;//prosedur2
	TampilHasil;//prosedur2
	readln;
end.