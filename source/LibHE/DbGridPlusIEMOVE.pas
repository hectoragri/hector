{ 01/06/2016 00:08:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/05/2015 23:59:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 05/06/2013 23:42:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/06/2013 23:46:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/05/2013 21:48:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.22)  }
{ 04/05/2013 11:33:05 (GMT+2:00) > [escriou2] checked in   }
{ 25/04/2013 23:08:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/08/2005 17:56:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 06/08/2003 16:24:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/07/2003 11:15:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
//function TDBControlGridVert.InternalMoveIE : Boolean;
// Affiche l'éditeur associé au champ courant et rend True.
// Rend False si la colonne n'est pas gérée par un DBControl.
var
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;
  R : TRect;
  OnCloseupTmp : TNotifyEditEvent;

const
  CheckBoxSize = 13;

  procedure IEMove(Rect : TRect);
  // Afficher l'éditeur dans la cellule
  begin
    // Si l'éditeur dérive d'un CheckBox ...
    if CurrentIE is TCustomCheckBox then
      with CurrentIE do
      begin
        // Le placer en fonction de l'alignement de la colonne
        case Columns[SelectedIndex].Alignment of
          taLeftJustify :
            R.Left   := Self.Left + Rect.Left + 2;
          taCenter :
            R.Left   := Self.Left + Rect.Left + 2 +(Rect.Right - Rect.Left - CheckBoxSize) shr 1;
          taRightJustify :
            R.Left   := Self.Left + Rect.Right - CheckBoxSize;
        end;
        R.Top    := Self.Top + Rect.Top + 2 + (Rect.Bottom - Rect.Top - CheckBoxSize) shr 1;
        R.Right  := CheckBoxSize;
        R.Bottom := CheckBoxSize;
      end
    else
      with CurrentIE do
      if GetBorderStyleProperty(CurrentIE) = bsNone then
         begin
        if (CurrentIE is TDBDicComboBox) then
           begin
             { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
             R.Left   := Self.Left + Rect.Left;
             R.Top    := Self.Top + Rect.Top-1;
             R.Right  := Rect.Right - Rect.Left;
             R.Bottom := Rect.Bottom - Rect.Top;
           end
         else
        if (CurrentIE is TDBHistoryComboBox) then
           begin
             { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
             R.Left   := Self.Left + Rect.Left;
             R.Top    := Self.Top + Rect.Top-1;
             R.Right  := Rect.Right - Rect.Left;
             R.Bottom := Rect.Bottom - Rect.Top;
           end
         else
        if (CurrentIE is TJvDBDateTimePicker) then
           begin
             { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
             R.Left   := Self.Left + Rect.Left;
             R.Top    := Self.Top + Rect.Top-1;
             R.Right  := Rect.Right - Rect.Left;
             R.Bottom := Rect.Bottom - Rect.Top+2;
           end
         else
           begin
             { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
             R.Left   := Self.Left + Rect.Left;
             R.Top    := Self.Top + Rect.Top;
             R.Right  := Rect.Right - Rect.Left;
             R.Bottom := Rect.Bottom - Rect.Top;
           end;
         end
         else
           begin
             { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
             R.Left   := Self.Left + Rect.Left;
             R.Top    := Self.Top + Rect.Top;
             R.Right  := Rect.Right - Rect.Left;
             R.Bottom := Rect.Bottom - Rect.Top;
           end;

(*
        if (CurrentIE is TCustomEdit) and
           (TEdit(CurrentIE).BorderStyle = bsNone) then
        begin
          { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
          Left   := Self.Left + Rect.Left;
          Top    := Self.Top + Rect.Top;
          Width  := Rect.Right - Rect.Left;
          Height := Rect.Bottom - Rect.Top;
        end
      else
        begin
          { Par défaut, on le place dans la cellule }
          Left   := Self.Left + Rect.Left+1;
          Top    := Self.Top + Rect.Top+1;
          Width  := Rect.Right - Rect.Left +2;
          Height := Rect.Bottom - Rect.Top +2;
        end;
*)
    if BorderStyle = bsSingle then
       with CurrentIE do
       begin
          { Par défaut, on le place dans la cellule }
          R.Left   := R.Left+1;
          R.Top    := R.Top+2;
          R.Right  := R.Right+2;
          R.Bottom := R.Bottom+2;
       end;
    CurrentIE.Left := R.Left;
    CurrentIE.Top := R.Top;
    CurrentIE.Width := R.Right;
    CurrentIE.Height := R.Bottom;
  end;

  procedure RefreshtextFromDictionnary;
  begin
      //Rafraichir le sous dictionnaire
      if CurrentIE is TDBDicComboBox then
         with CurrentIE as TDbDicComboBox do
         begin
           IEPrev := MasterDicBox;
           if Assigned (IEPrev) then
              begin
                IDMasterDic := 0;
                if IEPrev is TDBDicComboBox then
                   begin
                     try
                      if StoreID then
                         begin
                           IDLibelle := TDBDicComboBox(IEPrev).Field.AsInteger;
                           IDMasterDic := GetIDSousDicFromID (IDLibelle);
                         end
                       else
                         begin
                           Libelle := Fields [TDBDicComboBox(IEPrev).Field.Index].AsString;
                           IDMasterDic := GetIDSousDicFromLibelle (Libelle);
                         end;
                     except
                     end;
                   end;
                IDDictionary := IDMasterDic;
              end;
           if StoreID then
              Text := GetTextFromID (Field.AsInteger);
         end;
  end;

begin
  Result := False;
  
    // Grille en lecture seule
  if ReadOnly  or (not Assigned (SelectedField)) then
     begin
       InCanEditShow := False;
       Result := true;
       exit;
     end;

  if Assigned (SelectedField) then
     if SelectedField.ReadOnly then
        begin
          InCanEditShow := False;
          Result := true;
          exit;
        end;
  if Columns.Count = 0 then Exit;
  // Les colonnes sont initialisées

  if Columns.State = csCustomized then
     if Columns[selectedIndex].ReadOnly then
        begin
          SelectedField.ReadOnly := true;
          exit;
        end;

  if (CurrentIE <> nil) then
  // La cellule courante n'a pas changée : on la réaffiche
     begin
       RefreshTextFromDictionnary;
       IEMove(CellRect(Col, Row));
       if not IENoFocus and GridCanFocus then
          begin
           OnCloseupTmp := FOnCloseUp;
           try
            FOnCloseUp := nil;
            if CurrentIE.Visible then
               CurrentIE.SetFocus;
           finally
             fOnCloseup := OnCloseUpTmp;
           end;
          end;
       Result := True;
       Exit;
     end;

  InCanEditShow := True;
  try
    // Récupérer le DB éditeur de la colonne courante
    IE := GetInplaceEditor(SelectedField);

    if (IE <> nil) then
    // Un éditeur est trouvé
      begin
        HideEditor;
        CurrentIE := IE;
        StoreOldValue;

        { Conserver la WindowProc de l'inplace editor courant}
//HE 2003        IEPrevProc := Pointer(GetWindowLong(IEHandle(IE), GWL_WNDPROC));
        { Lui affecter la WindowProc modifiée }
//HE 2003       SetWindowLong(IEHandle(IE), GWL_WNDPROC, LongInt(FInplaceEditInstance));

      //Rafraichir le sous dictionnaire
//       RefreshTextFromDictionnary;

      // Afficher l'éditeur dans la cellule
      IEMove(CellRect(Col, Row));

      // Le rendre visible
      IE.Visible := True;
      IE.BringToFront;

      // Lui mettre le focus
      if not IENoFocus and GridCanFocus then
        IE.SetFocus;

// Tout sélectionner
      IESelectAll(IE);

// Positionner EditorMode  (InCanEditShow l'empêchera de rappeler UpdateEdit)
      ShowEditor;
      
      DoOnColEnter (self,selectedField.FieldName);
      Result := True;
    end;
  finally
    InCanEditShow := False;
  end;
end;

