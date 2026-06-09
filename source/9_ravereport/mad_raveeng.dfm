object RaveENG: TRaveENG
  OldCreateOrder = False
  Height = 180
  Width = 165
  object ENR: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECENR50 order by nom')
    AfterScroll = ENRAfterScroll
    Left = 48
    Top = 48
  end
  object DNR: TpFIBDataSet
    SelectSQL.Strings = (
      'select dic.LIBELLE,valeur,dic.idunite,dnr.idAmendement from'
      ' hecDNR50 dnr,hecdic50 dic'
      ' where '
      'dnr.IDelement=dic.idelement')
    Left = 48
    Top = 104
  end
  object DIC: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT * FROM HECDIC50')
    Left = 104
    Top = 48
  end
end
