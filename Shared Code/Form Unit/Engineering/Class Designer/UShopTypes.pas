unit UShopTypes;

{ TMS FNC Blox - Class Designer

  The types the demo draws: ordinary Delphi classes, nothing in them knows about the diagram. RTTI covers their fields,
  properties and public methods by default. }

interface

uses
  System.Generics.Collections;

type
  TEntity = class
  private
    FId: Integer;
  public
    function Validate: Boolean; virtual;
    property Id: Integer read FId write FId;
  end;

  TCustomer = class(TEntity)
  private
    FName: string;
    FEmail: string;
  public
    property Name: string read FName write FName;
    property Email: string read FEmail write FEmail;
  end;

  TProduct = class(TEntity)
  private
    FTitle: string;
    FPrice: Currency;
  public
    procedure Discount(APercentage: Double);
    property Title: string read FTitle write FTitle;
    property Price: Currency read FPrice write FPrice;
  end;

  TOrderLine = class
  private
    FProduct: TProduct;
    FQuantity: Integer;
  public
    function Total: Currency;
    property Product: TProduct read FProduct write FProduct;
    property Quantity: Integer read FQuantity write FQuantity;
  end;

  TOrder = class(TEntity)
  private
    FCustomer: TCustomer;
    FLines: TObjectList<TOrderLine>;
    FOrderDate: TDateTime;
    FPaid: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    function Total: Currency;
    property Customer: TCustomer read FCustomer write FCustomer;
    property Lines: TObjectList<TOrderLine> read FLines;
    property OrderDate: TDateTime read FOrderDate write FOrderDate;
    property Paid: Boolean read FPaid write FPaid;
  end;

  TWebOrder = class(TOrder)
  private
    FTrackingCode: string;
  public
    procedure Send(const AEmail: string);
    property TrackingCode: string read FTrackingCode write FTrackingCode;
  end;

implementation

uses
  System.SysUtils;

{ TEntity }

function TEntity.Validate: Boolean;
begin
  Result := FId > 0;
end;

{ TProduct }

procedure TProduct.Discount(APercentage: Double);
begin
  FPrice := FPrice * (1 - APercentage / 100);
end;

{ TOrderLine }

function TOrderLine.Total: Currency;
begin
  Result := FQuantity * FProduct.Price;
end;

{ TOrder }

constructor TOrder.Create;
begin
  inherited;
  FLines := TObjectList<TOrderLine>.Create;
end;

destructor TOrder.Destroy;
begin
  FLines.Free;
  inherited;
end;

function TOrder.Total: Currency;
var
  l: TOrderLine;
begin
  Result := 0;
  for l in FLines do
    Result := Result + l.Total;
end;

{ TWebOrder }

procedure TWebOrder.Send(const AEmail: string);
begin
  FTrackingCode := Format('%s-%d', [AEmail, Id]);
end;

end.
