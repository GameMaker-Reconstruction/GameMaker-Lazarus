unit BM32_Bitmap;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Math, Graphics, Support_Stream, BM32_Color;

type
  TBitmap32 = class(TObject)
  private
    s_w: Integer;
    s_h: Integer;
    s_data: PColor32Array;
    procedure CheckAlpha;
  public
    property Width: Integer read s_w;
    property Height: Integer read s_h;
    property Data: PColor32Array read s_data;
    property Bits: PColor32Array read s_data;

    // Authentic GM 8.1 constructors (exact RTTI overloads)
    constructor Create; overload;
    constructor Create(w, h: Integer); overload;
    constructor Create(w, h: Integer; col: TColor32); overload;
    constructor Create(bb32: TBitmap32); overload;
    constructor Create(bbb: TBitmap); overload;
    constructor Create(graph: TGraphic); overload;
    constructor CreateFromBitmap(bbb: TBitmap);
    constructor CreateFromFile(const fname: string);
    destructor Destroy; override;

    // Authentic GM 8.1 methods (exact RTTI signatures)
    procedure Clear;
    procedure Resize(neww, newh: Integer); overload;
    procedure Resize(neww, newh: Integer; col: TColor32); overload;
    procedure Resize(neww, newh: Integer; corner: Integer; col: TColor32); overload;
    procedure Crop(bound: Integer);
    procedure Stretch(neww, newh, quality: Integer);

    procedure Assign(bb32: TBitmap32); overload;
    procedure Assign(bbb: TBitmap); overload;
    procedure Assign(graph: TGraphic); overload;

    function LoadFromStream(str: CStream): Boolean;
    function SaveToStream(str: CStream): Boolean;
    function LoadFromImageFile(fname: string): Boolean;
    function SaveToImageFile(fname: string): Boolean;
    function LoadFromFile(const fname: string): Boolean;
    function SaveToFile(const fname: string): Boolean;

    function GetPixel(x, y: Integer): TColor32;
    procedure SetPixel(x, y: Integer; col: TColor32);
    procedure DrawPixel(x, y: Integer; col: TColor32; blendmode: Integer);
    procedure FillRect(x, y, w, h: Integer; col: TColor32; blendmode: Integer);
    procedure Fill(col: TColor32; blendmode: Integer = 0);

    procedure DrawPart(x, y: Integer; bm: TBitmap32; xo, yo, wo, ho: Integer; blendmode: Integer);
    procedure Draw(x, y: Integer; bm: TBitmap32; blendmode: Integer); overload;
    procedure Draw(canv: TCanvas; x, y: Integer); overload;
    procedure StretchDraw(canv: TCanvas; const r: TRect); overload;
    procedure StretchDraw(canv: TCanvas; x, y, w, h: Integer); overload;
    procedure DrawTiled(canv: TCanvas; const r: TRect; x, y: Integer; htiled, vtiled: Boolean);

    procedure ColorMaskedPart(x, y: Integer; bm: TBitmap32; xo, yo, wo, ho: Integer; col: TColor32);
    procedure ColorMasked(x, y: Integer; bm: TBitmap32; col: TColor32);

    procedure PaintPart(bm: TBitmap; x, y, xo, yo, wo, ho: Integer; blend: Boolean);
    procedure Paint(bm: TBitmap; x, y: Integer; blend: Boolean);
    procedure StretchPaintPart(bm: TBitmap; x, y, w, h, xo, yo, wo, ho: Integer; blend: Boolean);
    procedure StretchPaintTile(bm: TBitmap; x, y: Integer; w, h: Single;
      xo, yo, wo, ho: Integer; blend, htiled, vtiled: Boolean; actualw, actualh: Integer);
    procedure StretchPaintPart_old(bm: TBitmap; x, y, w, h, xo, yo, wo, ho: Integer; blend: Boolean);
    procedure StretchPaint(bm: TBitmap; x, y, w, h: Integer; blend: Boolean);

    function CreateBitmap: TBitmap;
    function GetBitmap: TBitmap;
    function GetIcon(size: Integer = 16): TBitmap;
    function BoundingBox(tolerance: Integer): TRect;

    function IsEmpty: Boolean;
    function HasTransparency: Boolean;
    function GetTransparentColor: TColor32;
  end;

implementation

uses
  FPImage, FPReadPNG, FPReadBMP, FPReadJPEG, FPReadGIF, BM32_PNG;

{ TBitmap32 }

procedure TBitmap32.CheckAlpha;
var
  i, n: Integer;
  hasAlpha: Boolean;
begin
  n := s_w * s_h;
  if (n <= 0) or (s_data = nil) then
    Exit;
  hasAlpha := False;
  for i := 0 to n - 1 do
  begin
    if s_data[i].a <> 0 then
    begin
      hasAlpha := True;
      Break;
    end;
  end;
  if not hasAlpha then
    for i := 0 to n - 1 do
      s_data[i].a := 255;
end;

constructor TBitmap32.Create;
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
end;

constructor TBitmap32.Create(w, h: Integer);
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
  if (w > 0) and (h > 0) then
  begin
    s_w := w;
    s_h := h;
    GetMem(s_data, 4 * s_w * s_h);
    FillChar(s_data^, 4 * s_w * s_h, 0);
  end;
end;

constructor TBitmap32.Create(w, h: Integer; col: TColor32);
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
  if (w > 0) and (h > 0) then
  begin
    s_w := w;
    s_h := h;
    GetMem(s_data, 4 * s_w * s_h);
    Fill(col, bmReplace);
  end;
end;

constructor TBitmap32.Create(bb32: TBitmap32);
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
  Assign(bb32);
end;

constructor TBitmap32.Create(bbb: TBitmap);
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
  Assign(bbb);
end;

constructor TBitmap32.Create(graph: TGraphic);
begin
  inherited Create;
  s_w := 0;
  s_h := 0;
  s_data := nil;
  Assign(graph);
end;

constructor TBitmap32.CreateFromBitmap(bbb: TBitmap);
begin
  Create(bbb);
end;

constructor TBitmap32.CreateFromFile(const fname: string);
begin
  Create;
  LoadFromImageFile(fname);
end;

destructor TBitmap32.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TBitmap32.Clear;
begin
  if (s_w > 0) and (s_h > 0) and (s_data <> nil) then
    FreeMem(s_data);
  s_data := nil;
  s_w := 0;
  s_h := 0;
end;

procedure TBitmap32.Resize(neww, newh: Integer);
begin
  if (neww > 0) and (newh > 0) then
  begin
    if (neww <> s_w) or (newh <> s_h) then
    begin
      Clear;
      s_w := neww;
      s_h := newh;
      GetMem(s_data, 4 * s_w * s_h);
    end;
    FillChar(s_data^, 4 * s_w * s_h, 0);
  end;
end;

procedure TBitmap32.Resize(neww, newh: Integer; col: TColor32);
begin
  if (neww > 0) and (newh > 0) then
  begin
    Resize(neww, newh);
    Fill(col, bmReplace);
  end;
end;

procedure TBitmap32.Resize(neww, newh: Integer; corner: Integer; col: TColor32);
var
  tmp: TBitmap32;
  dx, dy: Integer;
begin
  if (neww > 0) and (newh > 0) then
  begin
    if (neww <> s_w) or (newh <> s_h) then
    begin
      tmp := TBitmap32.Create(Self);
      try
        Resize(neww, newh, col);
        case corner of
          1: begin dx := 0; dy := newh - tmp.s_h; end;
          2: begin dx := (neww - tmp.s_w) div 2; dy := newh - tmp.s_h; end;
          3: begin dx := neww - tmp.s_w; dy := newh - tmp.s_h; end;
          4: begin dx := 0; dy := (newh - tmp.s_h) div 2; end;
          5: begin dx := (neww - tmp.s_w) div 2; dy := (newh - tmp.s_h) div 2; end;
          6: begin dx := neww - tmp.s_w; dy := (newh - tmp.s_h) div 2; end;
          7: begin dx := 0; dy := 0; end;
          8: begin dx := (neww - tmp.s_w) div 2; dy := 0; end;
          9: begin dx := neww - tmp.s_w; dy := 0; end;
        else
          dx := 0;
          dy := 0;
        end;
        Draw(dx, dy, tmp, bmReplace);
      finally
        tmp.Free;
      end;
    end;
  end;
end;

procedure TBitmap32.Crop(bound: Integer);
var
  r: TRect;
  nw, nh, cw, ch: Integer;
  tmp: TBitmap32;
begin
  r := BoundingBox(0);
  cw := r.Right - r.Left + 1;
  ch := r.Bottom - r.Top + 1;
  nw := cw + 2 * bound;
  nh := ch + 2 * bound;
  if (nw > 0) and (nh > 0) then
  begin
    tmp := TBitmap32.Create(Self);
    try
      Resize(nw, nh, c32Transparent);
      DrawPart(bound, bound, tmp, r.Left, r.Top, cw, ch, bmReplace);
    finally
      tmp.Free;
    end;
  end;
end;

procedure TBitmap32.Stretch(neww, newh, quality: Integer);
var
  tmp: TBitmap32;
  xscale, yscale: Double;
  x, y, i, j, sx, sy, idx, q2: Integer;
  sr, sg, sb, sa: Double;
  px: TColor32;
begin
  if (neww > 0) and (newh > 0) then
  begin
    if (neww <> s_w) or (newh <> s_h) then
    begin
      if (s_w <= 0) or (s_h <= 0) then
      begin
        Resize(neww, newh);
        Exit;
      end;
      tmp := TBitmap32.Create(Self);
      try
        Resize(neww, newh);
        xscale := neww / tmp.s_w;
        yscale := newh / tmp.s_h;
        if quality < 1 then
          quality := 1;
        q2 := quality * quality;
        for y := 0 to s_h - 1 do
        begin
          for x := 0 to s_w - 1 do
          begin
            sr := 0.0;
            sg := 0.0;
            sb := 0.0;
            sa := 0.0;
            for j := 0 to quality - 1 do
            begin
              sy := Floor((y + j / quality) / yscale);
              if sy < 0 then sy := 0
              else if sy >= tmp.s_h then sy := tmp.s_h - 1;
              for i := 0 to quality - 1 do
              begin
                sx := Floor((x + i / quality) / xscale);
                if sx < 0 then sx := 0
                else if sx >= tmp.s_w then sx := tmp.s_w - 1;
                px := tmp.s_data[sy * tmp.s_w + sx];
                if px.a <> 0 then
                begin
                  sr := sr + px.r;
                  sg := sg + px.g;
                  sb := sb + px.b;
                  sa := sa + px.a;
                end;
              end;
            end;
            idx := y * s_w + x;
            s_data[idx].r := Byte(Round(sr / q2));
            s_data[idx].g := Byte(Round(sg / q2));
            s_data[idx].b := Byte(Round(sb / q2));
            s_data[idx].a := Byte(Round(sa / q2));
          end;
        end;
      finally
        tmp.Free;
      end;
    end;
  end;
end;

procedure TBitmap32.Assign(bb32: TBitmap32);
begin
  if bb32 <> nil then
  begin
    if (bb32.s_w > 0) and (bb32.s_h > 0) and (bb32.s_data <> nil) then
    begin
      Resize(bb32.s_w, bb32.s_h);
      Move(bb32.s_data^, s_data^, 4 * s_w * s_h);
    end
    else
      Clear;
  end;
end;

procedure TBitmap32.Assign(bbb: TBitmap);
var
  src: TBitmap;
  needFree: Boolean;
  y, x: Integer;
  row: PColor32Array;
begin
  if bbb = nil then
    Exit;
  Clear;
  if (bbb.Width <= 0) or (bbb.Height <= 0) then
    Exit;

  needFree := False;
  if bbb.PixelFormat = pf32bit then
    src := bbb
  else
  begin
    src := TBitmap.Create;
    needFree := True;
    src.PixelFormat := pf32bit;
    src.SetSize(bbb.Width, bbb.Height);
    src.Canvas.Brush.Style := bsSolid;
    src.Canvas.Brush.Color := clWhite;
    src.Canvas.FillRect(Rect(0, 0, src.Width, src.Height));
    src.Canvas.Draw(0, 0, bbb);
  end;

  try
    s_w := src.Width;
    s_h := src.Height;
    GetMem(s_data, 4 * s_w * s_h);
    src.BeginUpdate(False);
    try
      for y := 0 to s_h - 1 do
      begin
        row := PColor32Array(src.ScanLine[y]);
        if row <> nil then
          Move(row^, s_data[y * s_w], 4 * s_w)
        else
          for x := 0 to s_w - 1 do
            s_data[y * s_w + x] := ColorToColor32(src.Canvas.Pixels[x, y], 255);
      end;
    finally
      src.EndUpdate(False);
    end;
    CheckAlpha;
  finally
    if needFree then
      src.Free;
  end;
end;

procedure TBitmap32.Assign(graph: TGraphic);
var
  tmp: TBitmap;
begin
  if graph = nil then
    Exit;
  Clear;
  if (graph.Width <= 0) or (graph.Height <= 0) then
    Exit;

  tmp := TBitmap.Create;
  try
    tmp.PixelFormat := pf32bit;
    tmp.SetSize(graph.Width, graph.Height);
    tmp.Canvas.Brush.Style := bsSolid;
    tmp.Canvas.Brush.Color := clWhite;
    tmp.Canvas.FillRect(Rect(0, 0, tmp.Width, tmp.Height));
    tmp.Canvas.Draw(0, 0, graph);
    Assign(tmp);
  finally
    tmp.Free;
  end;
end;

function TBitmap32.LoadFromStream(str: CStream): Boolean;
var
  ver: Integer;
  mem: TMemoryStream;
begin
  Result := False;
  if str = nil then
    Exit;
  try
    str.ReadBuffer(ver, 4);
    if ver <> 800 then
      Exit;
    Clear;
    str.ReadBuffer(s_w, 4);
    str.ReadBuffer(s_h, 4);
    if (s_w > 0) and (s_h > 0) then
    begin
      GetMem(s_data, 4 * s_w * s_h);
      mem := str.ReadStream;
      try
        if mem.Size >= 4 * s_w * s_h then
          mem.ReadBuffer(s_data^, 4 * s_w * s_h)
        else
          FillChar(s_data^, 4 * s_w * s_h, 0);
      finally
        mem.Free;
      end;
    end
    else
    begin
      s_w := 0;
      s_h := 0;
      s_data := nil;
    end;
    Result := True;
  except
    Clear;
    Result := False;
  end;
end;

function TBitmap32.SaveToStream(str: CStream): Boolean;
var
  ver: Integer;
  mem: TMemoryStream;
begin
  Result := False;
  if str = nil then
    Exit;
  try
    ver := 800;
    str.WriteBuffer(ver, 4);
    str.WriteBuffer(s_w, 4);
    str.WriteBuffer(s_h, 4);
    if (s_w > 0) and (s_h > 0) and (s_data <> nil) then
    begin
      mem := TMemoryStream.Create;
      try
        mem.WriteBuffer(s_data^, 4 * s_w * s_h);
        str.WriteStream(mem);
      finally
        mem.Free;
      end;
    end;
    Result := True;
  except
    Result := False;
  end;
end;

function TBitmap32.LoadFromImageFile(fname: string): Boolean;
var
  ext: string;
  fs: TFileStream;
  sig: array[0..3] of Byte;
  isPNG: Boolean;
  fpImg: TFPMemoryImage;
  reader: TFPCustomImageReader;
  x, y, idx: Integer;
  c: TFPColor;
  pic: TPicture;
begin
  Result := False;
  if not FileExists(fname) then
    Exit;

  isPNG := False;
  try
    fs := TFileStream.Create(fname, fmOpenRead or fmShareDenyNone);
    try
      if fs.Size >= 4 then
      begin
        fs.ReadBuffer(sig, 4);
        isPNG := (sig[0] = $89) and (sig[1] = $50) and (sig[2] = $4E) and (sig[3] = $47);
      end;
    finally
      fs.Free;
    end;
  except
    Exit;
  end;

  if isPNG then
  begin
    Result := LoadBitmap32FromPNG(Self, fname);
    if Result then
      CheckAlpha;
    Exit;
  end;

  ext := LowerCase(ExtractFileExt(fname));
  reader := nil;
  if ext = '.bmp' then
    reader := TFPReaderBMP.Create
  else if (ext = '.jpg') or (ext = '.jpeg') then
    reader := TFPReaderJPEG.Create
  else if ext = '.gif' then
    reader := TFPReaderGIF.Create;

  if reader <> nil then
  begin
    fpImg := TFPMemoryImage.Create(0, 0);
    try
      try
        fpImg.LoadFromFile(fname, reader);
        if (fpImg.Width > 0) and (fpImg.Height > 0) then
        begin
          Resize(fpImg.Width, fpImg.Height);
          for y := 0 to s_h - 1 do
          begin
            for x := 0 to s_w - 1 do
            begin
              c := fpImg.Colors[x, y];
              idx := y * s_w + x;
              s_data[idx].r := Byte(c.red shr 8);
              s_data[idx].g := Byte(c.green shr 8);
              s_data[idx].b := Byte(c.blue shr 8);
              s_data[idx].a := Byte(c.alpha shr 8);
            end;
          end;
          CheckAlpha;
          Result := True;
        end;
      except
        Result := False;
      end;
    finally
      fpImg.Free;
      reader.Free;
    end;
    if Result then
      Exit;
  end;

  // Fallback to LCL TPicture for ICO, WMF, or other formats
  pic := TPicture.Create;
  try
    try
      pic.LoadFromFile(fname);
      if (pic.Width > 0) and (pic.Height > 0) then
      begin
        Assign(pic.Graphic);
        Result := True;
      end;
    except
      Result := False;
    end;
  finally
    pic.Free;
  end;
end;

function TBitmap32.SaveToImageFile(fname: string): Boolean;
begin
  Result := SaveBitmap32ToPNG(Self, fname);
end;

function TBitmap32.LoadFromFile(const fname: string): Boolean;
begin
  Result := LoadFromImageFile(fname);
end;

function TBitmap32.SaveToFile(const fname: string): Boolean;
begin
  Result := SaveToImageFile(fname);
end;

function TBitmap32.GetPixel(x, y: Integer): TColor32;
begin
  Result := c32Transparent;
  if (x >= 0) and (y >= 0) and (x < s_w) and (y < s_h) and (s_data <> nil) then
    Result := s_data[y * s_w + x];
end;

procedure TBitmap32.SetPixel(x, y: Integer; col: TColor32);
begin
  if (x >= 0) and (y >= 0) and (x < s_w) and (y < s_h) and (s_data <> nil) then
    s_data[y * s_w + x] := col;
end;

procedure TBitmap32.DrawPixel(x, y: Integer; col: TColor32; blendmode: Integer);
begin
  FillRect(x, y, 1, 1, col, blendmode);
end;

procedure TBitmap32.FillRect(x, y, w, h: Integer; col: TColor32; blendmode: Integer);
var
  yy, xx, idx: Integer;
  inv, da, na, step: Integer;
  h1, s1, v1, a1: Byte;
  h2, s2, v2, a2: Byte;
begin
  if s_data = nil then
    Exit;
  if x < 0 then
  begin
    w := w + x;
    x := 0;
  end;
  if y < 0 then
  begin
    h := h + y;
    y := 0;
  end;
  if (x >= s_w) or (y >= s_h) then
    Exit;
  if x + w > s_w then
    w := s_w - x;
  if y + h > s_h then
    h := s_h - y;
  if (w <= 0) or (h <= 0) then
    Exit;

  for yy := y to y + h - 1 do
  begin
    idx := yy * s_w + x - 1;
    case blendmode of
      bmReplace:
        for xx := 0 to w - 1 do
        begin
          Inc(idx);
          s_data[idx] := col;
        end;

      bmBlend:
        if col.a <> 0 then
        begin
          if col.a = 255 then
          begin
            for xx := 0 to w - 1 do
            begin
              Inc(idx);
              s_data[idx] := col;
            end;
          end
          else
          begin
            inv := 256 - col.a;
            for xx := 0 to w - 1 do
            begin
              Inc(idx);
              if s_data[idx].a = 255 then
              begin
                s_data[idx].r := Byte((inv * s_data[idx].r + col.a * col.r) shr 8);
                s_data[idx].g := Byte((inv * s_data[idx].g + col.a * col.g) shr 8);
                s_data[idx].b := Byte((inv * s_data[idx].b + col.a * col.b) shr 8);
              end
              else
              begin
                da := (Integer(s_data[idx].a) * (255 - col.a)) div 255;
                na := da + col.a;
                s_data[idx].r := Byte((da * s_data[idx].r + col.a * col.r) div na);
                s_data[idx].g := Byte((da * s_data[idx].g + col.a * col.g) div na);
                s_data[idx].b := Byte((da * s_data[idx].b + col.a * col.b) div na);
                s_data[idx].a := Byte(na);
              end;
            end;
          end;
        end;

      bmErase:
        if col.a <> 0 then
        begin
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            if s_data[idx].a >= col.a then
              s_data[idx].a := s_data[idx].a - col.a
            else
              s_data[idx].a := 0;
          end;
        end;

      bmAddAlpha:
        if col.a <> 0 then
        begin
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            if Integer(s_data[idx].a) + Integer(col.a) <= 255 then
              s_data[idx].a := s_data[idx].a + col.a
            else
              s_data[idx].a := 255;
          end;
        end;

      bmHue:
        if col.a <> 0 then
        begin
          Color32ToHSV(col, h2, s2, v2, a2);
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            Color32ToHSV(s_data[idx], h1, s1, v1, a1);
            s_data[idx] := HSVToColor32(h2, s1, v1, a1);
          end;
        end;

      bmDarken:
        if col.a <> 0 then
        begin
          step := (col.a shr 4) + 1;
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            if s_data[idx].r >= step then s_data[idx].r := s_data[idx].r - step else s_data[idx].r := 0;
            if s_data[idx].g >= step then s_data[idx].g := s_data[idx].g - step else s_data[idx].g := 0;
            if s_data[idx].b >= step then s_data[idx].b := s_data[idx].b - step else s_data[idx].b := 0;
          end;
        end;

      bmLighten:
        if col.a <> 0 then
        begin
          step := (col.a shr 4) + 1;
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            if Integer(s_data[idx].r) + step <= 255 then s_data[idx].r := s_data[idx].r + step else s_data[idx].r := 255;
            if Integer(s_data[idx].g) + step <= 255 then s_data[idx].g := s_data[idx].g + step else s_data[idx].g := 255;
            if Integer(s_data[idx].b) + step <= 255 then s_data[idx].b := s_data[idx].b + step else s_data[idx].b := 255;
          end;
        end;

      bmSaturate:
        if col.a <> 0 then
        begin
          step := (col.a shr 4) + 1;
          for xx := 0 to w - 1 do
          begin
            Inc(idx);
            Color32ToHSV(s_data[idx], h1, s1, v1, a1);
            if s1 <> 0 then
            begin
              if Integer(s1) + step <= 255 then
                s_data[idx] := HSVToColor32(h1, s1 + step, v1, a1)
              else
                s_data[idx] := HSVToColor32(h1, 255, v1, a1);
            end;
          end;
        end;
    end;
  end;
end;

procedure TBitmap32.Fill(col: TColor32; blendmode: Integer);
var
  i, n: Integer;
begin
  if s_data = nil then
    Exit;
  if blendmode <> bmReplace then
  begin
    FillRect(0, 0, s_w, s_h, col, blendmode);
    Exit;
  end;
  n := s_w * s_h;
  for i := 0 to n - 1 do
    s_data[i] := col;
end;

procedure TBitmap32.DrawPart(x, y: Integer; bm: TBitmap32; xo, yo, wo, ho: Integer; blendmode: Integer);
var
  yy, xx, si, di: Integer;
  sa, inv, da, na, step: Integer;
  h1, s1, v1, a1: Byte;
  h2, s2, v2, a2: Byte;
begin
  if (bm = nil) or (bm.s_data = nil) or (s_data = nil) then
    Exit;

  if xo < 0 then
  begin
    x := x - xo;
    wo := wo + xo;
    xo := 0;
  end;
  if yo < 0 then
  begin
    y := y - yo;
    ho := ho + yo;
    yo := 0;
  end;
  if xo + wo > bm.s_w then
    wo := bm.s_w - xo;
  if yo + ho > bm.s_h then
    ho := bm.s_h - yo;

  if x < 0 then
  begin
    xo := xo - x;
    wo := wo + x;
    x := 0;
  end;
  if y < 0 then
  begin
    yo := yo - y;
    ho := ho + y;
    y := 0;
  end;
  if x + wo > s_w then
    wo := s_w - x;
  if y + ho > s_h then
    ho := s_h - y;

  if (wo <= 0) or (ho <= 0) then
    Exit;

  for yy := yo to yo + ho - 1 do
  begin
    si := yy * bm.s_w + xo - 1;
    di := (yy + y - yo) * s_w + x - 1;
    case blendmode of
      bmReplace:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          s_data[di] := bm.s_data[si];
        end;

      bmBlend:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            if sa = 255 then
              s_data[di] := bm.s_data[si]
            else if s_data[di].a = 255 then
            begin
              inv := 256 - sa;
              s_data[di].r := Byte((inv * s_data[di].r + sa * bm.s_data[si].r) shr 8);
              s_data[di].g := Byte((inv * s_data[di].g + sa * bm.s_data[si].g) shr 8);
              s_data[di].b := Byte((inv * s_data[di].b + sa * bm.s_data[si].b) shr 8);
            end
            else
            begin
              da := (Integer(s_data[di].a) * (255 - sa)) div 255;
              na := da + sa;
              s_data[di].r := Byte((da * s_data[di].r + sa * bm.s_data[si].r) div na);
              s_data[di].g := Byte((da * s_data[di].g + sa * bm.s_data[si].g) div na);
              s_data[di].b := Byte((da * s_data[di].b + sa * bm.s_data[si].b) div na);
              s_data[di].a := Byte(na);
            end;
          end;
        end;

      bmErase:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            if s_data[di].a >= sa then
              s_data[di].a := s_data[di].a - sa
            else
              s_data[di].a := 0;
          end;
        end;

      bmAddAlpha:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            if Integer(s_data[di].a) + sa <= 255 then
              s_data[di].a := s_data[di].a + sa
            else
              s_data[di].a := 255;
          end;
        end;

      bmHue:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          if bm.s_data[si].a <> 0 then
          begin
            Color32ToHSV(s_data[di], h1, s1, v1, a1);
            Color32ToHSV(bm.s_data[si], h2, s2, v2, a2);
            s_data[di] := HSVToColor32(h2, s1, v1, a1);
          end;
        end;

      bmDarken:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            step := (sa shr 4) + 1;
            if s_data[di].r >= step then s_data[di].r := s_data[di].r - step else s_data[di].r := 0;
            if s_data[di].g >= step then s_data[di].g := s_data[di].g - step else s_data[di].g := 0;
            if s_data[di].b >= step then s_data[di].b := s_data[di].b - step else s_data[di].b := 0;
          end;
        end;

      bmLighten:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            step := (sa shr 4) + 1;
            if Integer(s_data[di].r) + step <= 255 then s_data[di].r := s_data[di].r + step else s_data[di].r := 255;
            if Integer(s_data[di].g) + step <= 255 then s_data[di].g := s_data[di].g + step else s_data[di].g := 255;
            if Integer(s_data[di].b) + step <= 255 then s_data[di].b := s_data[di].b + step else s_data[di].b := 255;
          end;
        end;

      bmSaturate:
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(di);
          sa := bm.s_data[si].a;
          if sa <> 0 then
          begin
            step := (sa shr 4) + 1;
            Color32ToHSV(s_data[di], h1, s1, v1, a1);
            if s1 <> 0 then
            begin
              if Integer(s1) + step <= 255 then
                s_data[di] := HSVToColor32(h1, s1 + step, v1, a1)
              else
                s_data[di] := HSVToColor32(h1, 255, v1, a1);
            end;
          end;
        end;
    end;
  end;
end;

procedure TBitmap32.Draw(x, y: Integer; bm: TBitmap32; blendmode: Integer);
begin
  if bm <> nil then
    DrawPart(x, y, bm, 0, 0, bm.s_w, bm.s_h, blendmode);
end;

procedure TBitmap32.Draw(canv: TCanvas; x, y: Integer);
var
  tmp: TBitmap;
begin
  if (canv = nil) or IsEmpty then
    Exit;
  tmp := CreateBitmap;
  try
    canv.Draw(x, y, tmp);
  finally
    tmp.Free;
  end;
end;

procedure TBitmap32.StretchDraw(canv: TCanvas; const r: TRect);
var
  tmp: TBitmap;
begin
  if (canv = nil) or IsEmpty then
    Exit;
  tmp := CreateBitmap;
  try
    canv.StretchDraw(r, tmp);
  finally
    tmp.Free;
  end;
end;

procedure TBitmap32.StretchDraw(canv: TCanvas; x, y, w, h: Integer);
begin
  StretchDraw(canv, Rect(x, y, x + w, y + h));
end;

procedure TBitmap32.DrawTiled(canv: TCanvas; const r: TRect; x, y: Integer; htiled, vtiled: Boolean);
var
  tmp: TBitmap;
  w, h, sx, sy, px, py: Integer;
begin
  if (canv = nil) or IsEmpty then
    Exit;
  w := r.Right - r.Left;
  h := r.Bottom - r.Top;
  if (w <= 0) or (h <= 0) then
    Exit;

  tmp := CreateBitmap;
  try
    sx := x;
    if htiled then
    begin
      sx := sx mod s_w;
      if sx > 0 then sx := sx - s_w;
    end;
    sy := y;
    if vtiled then
    begin
      sy := sy mod s_h;
      if sy > 0 then sy := sy - s_h;
    end;

    py := sy;
    repeat
      px := sx;
      repeat
        canv.Draw(r.Left + px, r.Top + py, tmp);
        if not htiled then Break;
        Inc(px, s_w);
      until px >= w;
      if not vtiled then Break;
      Inc(py, s_h);
    until py >= h;
  finally
    tmp.Free;
  end;
end;

procedure TBitmap32.ColorMaskedPart(x, y: Integer; bm: TBitmap32; xo, yo, wo, ho: Integer; col: TColor32);
var
  yy, xx, si, di: Integer;
  ma, inv: Integer;
begin
  if (bm = nil) or (bm.s_data = nil) or (s_data = nil) then
    Exit;

  if xo < 0 then
  begin
    x := x - xo;
    wo := wo + xo;
    xo := 0;
  end;
  if yo < 0 then
  begin
    y := y - yo;
    ho := ho + yo;
    yo := 0;
  end;
  if xo + wo > bm.s_w then
    wo := bm.s_w - xo;
  if yo + ho > bm.s_h then
    ho := bm.s_h - yo;

  if x < 0 then
  begin
    xo := xo - x;
    wo := wo + x;
    x := 0;
  end;
  if y < 0 then
  begin
    yo := yo - y;
    ho := ho + y;
    y := 0;
  end;
  if x + wo > s_w then
    wo := s_w - x;
  if y + ho > s_h then
    ho := s_h - y;

  if (wo <= 0) or (ho <= 0) then
    Exit;

  for yy := yo to yo + ho - 1 do
  begin
    si := yy * bm.s_w + xo - 1;
    di := (yy + y - yo) * s_w + x - 1;
    for xx := 0 to wo - 1 do
    begin
      Inc(si);
      Inc(di);
      ma := bm.s_data[si].a;
      if ma <> 0 then
      begin
        if ma = 255 then
          s_data[di] := col
        else
        begin
          inv := 256 - ma;
          s_data[di].r := Byte((inv * s_data[di].r + ma * col.r) shr 8);
          s_data[di].g := Byte((inv * s_data[di].g + ma * col.g) shr 8);
          s_data[di].b := Byte((inv * s_data[di].b + ma * col.b) shr 8);
          s_data[di].a := Byte((inv * s_data[di].a + ma * col.a) shr 8);
        end;
      end;
    end;
  end;
end;

procedure TBitmap32.ColorMasked(x, y: Integer; bm: TBitmap32; col: TColor32);
begin
  if bm <> nil then
    ColorMaskedPart(x, y, bm, 0, 0, bm.s_w, bm.s_h, col);
end;

procedure TBitmap32.PaintPart(bm: TBitmap; x, y, xo, yo, wo, ho: Integer; blend: Boolean);
var
  yy, xx, si, dx, sa, inv: Integer;
  row: PColor32Array;
begin
  if (bm = nil) or (s_data = nil) or (bm.PixelFormat <> pf32bit) then
    Exit;

  if xo < 0 then
  begin
    x := x - xo;
    wo := wo + xo;
    xo := 0;
  end;
  if yo < 0 then
  begin
    y := y - yo;
    ho := ho + yo;
    yo := 0;
  end;
  if xo + wo > s_w then
    wo := s_w - xo;
  if yo + ho > s_h then
    ho := s_h - yo;

  if x < 0 then
  begin
    xo := xo - x;
    wo := wo + x;
    x := 0;
  end;
  if y < 0 then
  begin
    yo := yo - y;
    ho := ho + y;
    y := 0;
  end;
  if x + wo > bm.Width then
    wo := bm.Width - x;
  if y + ho > bm.Height then
    ho := bm.Height - y;

  if (wo <= 0) or (ho <= 0) then
    Exit;

  bm.BeginUpdate(False);
  try
    if blend then
    begin
      for yy := yo to yo + ho - 1 do
      begin
        row := PColor32Array(bm.ScanLine[yy + y - yo]);
        si := yy * s_w + xo - 1;
        dx := x - 1;
        for xx := 0 to wo - 1 do
        begin
          Inc(si);
          Inc(dx);
          sa := s_data[si].a;
          if sa <> 0 then
          begin
            if sa = 255 then
              row[dx] := s_data[si]
            else
            begin
              inv := 256 - sa;
              row[dx].r := Byte((inv * row[dx].r + sa * s_data[si].r) shr 8);
              row[dx].g := Byte((inv * row[dx].g + sa * s_data[si].g) shr 8);
              row[dx].b := Byte((inv * row[dx].b + sa * s_data[si].b) shr 8);
              row[dx].a := 255;
            end;
          end;
        end;
      end;
    end
    else
    begin
      for yy := yo to yo + ho - 1 do
      begin
        row := PColor32Array(bm.ScanLine[yy + y - yo]);
        Move(s_data[yy * s_w + xo], row[x], 4 * wo);
      end;
    end;
  finally
    bm.EndUpdate(False);
  end;
end;

procedure TBitmap32.Paint(bm: TBitmap; x, y: Integer; blend: Boolean);
begin
  PaintPart(bm, x, y, 0, 0, s_w, s_h, blend);
end;

procedure TBitmap32.StretchPaintPart_old(bm: TBitmap; x, y, w, h, xo, yo, wo, ho: Integer; blend: Boolean);
var
  dx, dy: Double;
  fx, fy: Double;
  yy, xx, sy, sx, si, sa, inv: Integer;
  row: PColor32Array;
begin
  if (bm = nil) or (s_data = nil) or (bm.PixelFormat <> pf32bit) then
    Exit;
  if (wo <= 0) or (ho <= 0) or (w <= 0) or (h <= 0) then
    Exit;
  if (wo = w) and (ho = h) then
  begin
    PaintPart(bm, x, y, xo, yo, wo, ho, blend);
    Exit;
  end;

  dx := wo / w;
  dy := ho / h;
  fy := yo - dy;

  bm.BeginUpdate(False);
  try
    for yy := y to y + h - 1 do
    begin
      fy := fy + dy;
      if (yy >= 0) and (yy < bm.Height) then
      begin
        sy := Floor(fy + 1e-6);
        if (sy >= 0) and (sy < s_h) then
        begin
          row := PColor32Array(bm.ScanLine[yy]);
          fx := xo - dx;
          for xx := x to x + w - 1 do
          begin
            fx := fx + dx;
            if (xx >= 0) and (xx < bm.Width) then
            begin
              sx := Floor(fx + 1e-6);
              if (sx >= 0) and (sx < s_w) then
              begin
                si := sy * s_w + sx;
                if blend then
                begin
                  sa := s_data[si].a;
                  if sa <> 0 then
                  begin
                    if sa = 255 then
                      row[xx] := s_data[si]
                    else
                    begin
                      inv := 256 - sa;
                      row[xx].r := Byte((inv * row[xx].r + sa * s_data[si].r) shr 8);
                      row[xx].g := Byte((inv * row[xx].g + sa * s_data[si].g) shr 8);
                      row[xx].b := Byte((inv * row[xx].b + sa * s_data[si].b) shr 8);
                      row[xx].a := 255;
                    end;
                  end;
                end
                else
                  row[xx] := s_data[si];
              end;
            end;
          end;
        end;
      end;
    end;
  finally
    bm.EndUpdate(False);
  end;
end;

procedure TBitmap32.StretchPaintPart(bm: TBitmap; x, y, w, h, xo, yo, wo, ho: Integer; blend: Boolean);
var
  stepX, stepY: Cardinal;
  startX, startY: Cardinal;
  curX, curY: Cardinal;
  x1, x2, y1, y2: Integer;
  yy, xx, rowBase, sx, sy: Integer;
  row: PColor32Array;
  srcPx, dstPx: TColor32;
  sa, inv: Integer;
begin
  if (bm = nil) or (s_data = nil) or (bm.PixelFormat <> pf32bit) then
    Exit;
  if (wo <= 0) or (ho <= 0) or (w <= 0) or (h <= 0) then
    Exit;
  if (x >= bm.Width) or (y >= bm.Height) then
    Exit;

  if (w = wo) and (h = ho) then
  begin
    PaintPart(bm, x, y, xo, yo, wo, ho, blend);
    Exit;
  end;

  stepX := Cardinal((Int64(wo) shl 16) div w);
  stepY := Cardinal((Int64(ho) shl 16) div h);
  startX := Cardinal(xo shl 16);
  startY := Cardinal(yo shl 16);

  x1 := x;
  x2 := x + w - 1;
  y1 := y;
  y2 := y + h - 1;

  if y1 < 0 then
  begin
    startY := startY + stepY * Cardinal(-y1);
    y1 := 0;
  end;
  if y2 >= bm.Height then
    y2 := bm.Height - 1;
  if y2 < y1 then
    Exit;

  if x1 < 0 then
  begin
    startX := startX + stepX * Cardinal(-x1);
    x1 := 0;
  end;
  if x2 >= bm.Width then
    x2 := bm.Width - 1;
  if x2 < x1 then
    Exit;

  bm.BeginUpdate(False);
  try
    curY := startY;
    if blend then
    begin
      for yy := y1 to y2 do
      begin
        row := PColor32Array(bm.ScanLine[yy]);
        sy := Integer(curY shr 16);
        if sy >= s_h then sy := s_h - 1;
        rowBase := sy * s_w;
        curX := startX;
        for xx := x1 to x2 do
        begin
          sx := Integer(curX shr 16);
          if sx >= s_w then sx := s_w - 1;
          srcPx := s_data[rowBase + sx];
          sa := srcPx.a;
          if sa <> 0 then
          begin
            if sa = 255 then
              row[xx] := srcPx
            else
            begin
              inv := 255 - sa;
              dstPx := row[xx];
              dstPx.r := Byte((inv * dstPx.r + sa * srcPx.r) shr 8);
              dstPx.g := Byte((inv * dstPx.g + sa * srcPx.g) shr 8);
              dstPx.b := Byte((inv * dstPx.b + sa * srcPx.b) shr 8);
              dstPx.a := 255;
              row[xx] := dstPx;
            end;
          end;
          Inc(curX, stepX);
        end;
        Inc(curY, stepY);
      end;
    end
    else
    begin
      for yy := y1 to y2 do
      begin
        row := PColor32Array(bm.ScanLine[yy]);
        sy := Integer(curY shr 16);
        if sy >= s_h then sy := s_h - 1;
        rowBase := sy * s_w;
        curX := startX;
        for xx := x1 to x2 do
        begin
          sx := Integer(curX shr 16);
          if sx >= s_w then sx := s_w - 1;
          row[xx] := s_data[rowBase + sx];
          Inc(curX, stepX);
        end;
        Inc(curY, stepY);
      end;
    end;
  finally
    bm.EndUpdate(False);
  end;
end;

procedure TBitmap32.StretchPaint(bm: TBitmap; x, y, w, h: Integer; blend: Boolean);
begin
  StretchPaintPart(bm, x, y, w, h, 0, 0, s_w, s_h, blend);
end;

procedure TBitmap32.StretchPaintTile(bm: TBitmap; x, y: Integer; w, h: Single;
  xo, yo, wo, ho: Integer; blend, htiled, vtiled: Boolean; actualw, actualh: Integer);
var
  stepX, stepY: Cardinal;
  startX, startY: Cardinal;
  curX, curY: Cardinal;
  x1, x2, y1, y2: Integer;
  yy, xx, rowBase, sx, sy: Integer;
  row: PColor32Array;
  srcPx, dstPx: TColor32;
  sa, inv: Integer;
begin
  if (bm = nil) or (s_data = nil) or (bm.PixelFormat <> pf32bit) then
    Exit;
  if (wo <= 0) or (ho <= 0) or (w <= 0.0) or (h <= 0.0) then
    Exit;
  if (x >= bm.Width) or (y >= bm.Height) then
    Exit;

  stepX := Cardinal(Floor((wo / w) * 65536.0));
  stepY := Cardinal(Floor((ho / h) * 65536.0));
  if stepX = 0 then stepX := 1;
  if stepY = 0 then stepY := 1;

  startX := Cardinal(xo shl 16);
  startY := Cardinal(yo shl 16);

  x1 := x;
  x2 := Floor(x + w) - 1;
  y1 := y;
  y2 := Floor(y + h) - 1;

  if (not vtiled) and (y2 < 0) then Exit;
  if (not htiled) and (x2 < 0) then Exit;

  if y1 < 0 then
  begin
    startY := (startY + stepY * Cardinal(-y1)) mod Cardinal(ho shl 16);
    y1 := 0;
  end;
  if actualh > bm.Height then actualh := bm.Height;
  if (not vtiled) and (y2 >= actualh) then y2 := actualh - 1;
  if y1 >= actualh then Exit;

  if x1 < 0 then
  begin
    startX := (startX + stepX * Cardinal(-x1)) mod Cardinal(wo shl 16);
    x1 := 0;
  end;
  if actualw > bm.Width then actualw := bm.Width;
  if (not htiled) and (x2 >= actualw) then x2 := actualw - 1;
  if x1 >= actualw then Exit;

  bm.BeginUpdate(False);
  try
    curY := startY;
    if blend then
    begin
      for yy := y1 to actualh - 1 do
      begin
        row := PColor32Array(bm.ScanLine[yy]);
        sy := Integer(curY shr 16);
        if sy >= s_h then sy := s_h - 1;
        rowBase := sy * s_w;
        curX := startX;
        for xx := x1 to actualw - 1 do
        begin
          sx := Integer(curX shr 16);
          if sx >= s_w then sx := s_w - 1;
          srcPx := s_data[rowBase + sx];
          sa := srcPx.a;
          if sa <> 0 then
          begin
            if sa = 255 then
              row[xx] := srcPx
            else
            begin
              inv := 255 - sa;
              dstPx := row[xx];
              dstPx.r := Byte((inv * dstPx.r + sa * srcPx.r) shr 8);
              dstPx.g := Byte((inv * dstPx.g + sa * srcPx.g) shr 8);
              dstPx.b := Byte((inv * dstPx.b + sa * srcPx.b) shr 8);
              dstPx.a := 255;
              row[xx] := dstPx;
            end;
          end;
          Inc(curX, stepX);
          if Integer(curX shr 16) >= wo then
          begin
            if not htiled then Break;
            curX := 0;
          end;
        end;
        Inc(curY, stepY);
        if Integer(curY shr 16) >= ho then
        begin
          if not vtiled then Break;
          curY := 0;
        end;
      end;
    end
    else
    begin
      for yy := y1 to actualh - 1 do
      begin
        row := PColor32Array(bm.ScanLine[yy]);
        sy := Integer(curY shr 16);
        if sy >= s_h then sy := s_h - 1;
        rowBase := sy * s_w;
        curX := startX;
        for xx := x1 to actualw - 1 do
        begin
          sx := Integer(curX shr 16);
          if sx >= s_w then sx := s_w - 1;
          if (xx >= bm.Width) or (rowBase + sx >= s_w * s_h) then
            Exit;
          row[xx] := s_data[rowBase + sx];
          Inc(curX, stepX);
          if Integer(curX shr 16) >= wo then
          begin
            if not htiled then Break;
            curX := 0;
          end;
        end;
        Inc(curY, stepY);
        if Integer(curY shr 16) >= ho then
        begin
          if not vtiled then Break;
          Dec(curY, Cardinal(ho shl 16));
        end;
      end;
    end;
  finally
    bm.EndUpdate(False);
  end;
end;

function TBitmap32.CreateBitmap: TBitmap;
begin
  Result := TBitmap.Create;
  Result.PixelFormat := pf32bit;
  if (s_w > 0) and (s_h > 0) then
  begin
    Result.SetSize(s_w, s_h);
    Paint(Result, 0, 0, False);
  end;
end;

function TBitmap32.GetBitmap: TBitmap;
begin
  Result := CreateBitmap;
end;

function TBitmap32.GetIcon(size: Integer): TBitmap;
var
  nw, nh: Integer;
  tmp: TBitmap32;
begin
  Result := TBitmap.Create;
  Result.PixelFormat := pf32bit;
  Result.SetSize(size, size);
  Result.Canvas.Brush.Style := bsSolid;
  Result.Canvas.Brush.Color := clWhite;
  Result.Canvas.FillRect(Rect(0, 0, size, size));

  if (s_w > 0) and (s_h > 0) and (s_data <> nil) then
  begin
    if s_h >= s_w then
    begin
      nh := size;
      nw := Max(1, Round(size * s_w / s_h));
    end
    else
    begin
      nw := size;
      nh := Max(1, Round(size * s_h / s_w));
    end;
    tmp := TBitmap32.Create(Self);
    try
      tmp.Stretch(nw, nh, 2);
      tmp.Paint(Result, (size - nw) div 2, (size - nh) div 2, True);
    finally
      tmp.Free;
    end;
    Result.Canvas.Pixels[0, size - 1] := clWhite;
  end;
end;

function TBitmap32.BoundingBox(tolerance: Integer): TRect;
var
  x, y: Integer;
begin
  Result := Rect(s_w - 1, s_h - 1, 0, 0);
  if (s_data = nil) or (s_w <= 0) or (s_h <= 0) then
    Exit;
  for y := 0 to s_h - 1 do
  begin
    for x := 0 to s_w - 1 do
    begin
      if s_data[y * s_w + x].a > tolerance then
      begin
        if x < Result.Left then Result.Left := x;
        if x > Result.Right then Result.Right := x;
        if y < Result.Top then Result.Top := y;
        if y > Result.Bottom then Result.Bottom := y;
      end;
    end;
  end;
end;

function TBitmap32.IsEmpty: Boolean;
begin
  Result := (s_w <= 0) or (s_h <= 0) or (s_data = nil);
end;

function TBitmap32.HasTransparency: Boolean;
var
  i, n: Integer;
begin
  Result := False;
  n := s_w * s_h;
  if (n <= 0) or (s_data = nil) then
    Exit;
  for i := 0 to n - 1 do
  begin
    if s_data[i].a < 255 then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function TBitmap32.GetTransparentColor: TColor32;
begin
  if (s_w > 0) and (s_h > 0) then
    Result := GetPixel(0, s_h - 1)
  else
    Result := c32Transparent;
end;

end.
