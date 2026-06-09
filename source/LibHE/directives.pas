{$D+,L+,R-}
{.$define UseSoapOnly}
{.$define UseFIB}
{$define UseFIBPlus}
{.$define UseXML}
{$ifdef UseFIB}
  {$define useFIBIBO}
  {$define useFIBFIBPlus}
{$endif}
{$ifdef UseFIBPlus}
  {$define useFIBFIBPlus}
{$endif}

{$ifdef ver310} //xe10
{$define ver230_PLUS}
{$endif}

{$ifdef ver290} //xe8
{$define ver230_PLUS}
{$endif}

{$ifdef ver230} //xe2
{$define ver230_PLUS}
{$endif}

////
{$ifdef UseBDe}
{$ifdef UseFIB}
*** Error ***
{$endif}
{$ifdef UseIBX}
*** Error ***
{$endif}
{$endif}
{$ifdef UseFIB}
{$ifdef UseBDE}
*** Error ***
{$endif}
{$ifdef UseIBX}
*** Error ***
{$endif}
{$endif}
{$ifdef UseIBX}
{$ifdef UseBDE}
*** Error ***
{$endif}
{$ifdef UseFIB}
*** Error ***
{$endif}
{$endif}

