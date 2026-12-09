program magic;

{$mode objfpc}{$H+}

uses
  SysUtils, Base64;

const
  Aruna: array[1..12] of string = (
    'QSBQYXJ0cmlkZ2UgaW4gYSBQZWFyIFRyZWU=',
    'VHdvIFR1cnRsZSBEb3Zlcw==',
    'VGhyZWUgRnJlbmNoIEhlbnM=',
    'Rm91ciBDYWxsaW5nIEJpcmRz',
    'Rml2ZSBHb2xkZW4gUmluZ3M=',
    'U2l4IEdlZXNlIGEgTGF5aW5n',
    'U2V2ZW4gU3dhbnMgYSBTd2ltbWluZw==',
    'RWlnaHQgTWFpZHMgYSBNaWxraW5n',
    'TmluZSBMYWRpZXMgRGFuY2luZw==',
    'VGVuIExvcmRzIGEgTGVhcGluZw==',
    'RWxldmVuIFBpcGVycyBQaXBpbmc=',
    'VHdlbHZlIERydW1tZXJzIERydW1taW5n'
  );

var
  d, i: Integer;

function Suffix(n: Integer): string;
begin
  case n mod 10 of
    1: if n <> 11 then Result := 'st' else Result := 'th';
    2: if n <> 12 then Result := 'nd' else Result := 'th';
    3: if n <> 13 then Result := 'rd' else Result := 'th';
  else
    Result := 'th';
  end;
end;

procedure TypeOut(const S: string; DelayMs: Integer = 30);
var
  c: Char;
begin
  for c in S do
  begin
    Write(c);
    Sleep(DelayMs);
  end;
  WriteLn;
end;

begin
  for d := 1 to 12 do
  begin
    TypeOut(
      'On the ' + IntToStr(d) + Suffix(d) +
      DecodeStringBase64('IGRheSBvZiBDaHJpc3RtYXMsIG15IHRydWUgbG92ZSBnYXZlIHRvIG1lOg=='),
      25
    );

    for i := 1 to d do
      TypeOut(DecodeStringBase64(Aruna[i]), 20);

    WriteLn;
    Sleep(400); // pause between verses
  end;
end.

