#property copyright "Victor Americo"
#property link      "https://www.mql5.com"
#property version   "1.00"
#property indicator_chart_window
#property indicator_buffers 5
#property indicator_plots   1
#property indicator_type1   DRAW_COLOR_CANDLES
#property indicator_color1 clrRed,clrGray

input int VolumePeriod = 10;

double OpenBuffer[];
double HighBuffer[];  
double LowBuffer[];
double CloseBuffer[];
double ColorBuffer[];

int period_copy;

int OnInit()
{
   period_copy = VolumePeriod;
   
   SetIndexBuffer(0, OpenBuffer, INDICATOR_DATA);
   SetIndexBuffer(1, HighBuffer, INDICATOR_DATA);
   SetIndexBuffer(2, LowBuffer, INDICATOR_DATA);
   SetIndexBuffer(3, CloseBuffer, INDICATOR_DATA);
   SetIndexBuffer(4, ColorBuffer, INDICATOR_COLOR_INDEX);
   
   if(VolumePeriod <= 0)
   {
      Print("Erro: Periodo deve ser maior que 0");
      return(INIT_PARAMETERS_INCORRECT);
   }
   
   return(INIT_SUCCEEDED);
}


int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime& time[],
                const double& open[],
                const double& high[],
                const double& low[],
                const double& close[],
                const long& tick_volume[],
                const long& volume[],
                const int& spread[])
{
   if(rates_total < VolumePeriod)
   {
      return 0;
   }
   
   int start_pos = prev_calculated;
   if(start_pos < VolumePeriod - 1)
      start_pos = VolumePeriod - 1;
   
   for(int i = start_pos; i < rates_total; i++)
   {
      double soma = 0;
      for(int j = 0; j < VolumePeriod; j++)
      {
         soma += volume[i - j];
      }
      
      double media = soma / VolumePeriod;
      
      if(volume[i] > media)
      {
         ColorBuffer[i] = 0;
      }
      else
      {
         ColorBuffer[i] = 1;
      }
      
      OpenBuffer[i] = open[i];
      HighBuffer[i] = high[i];
      LowBuffer[i] = low[i];
      CloseBuffer[i] = close[i];
   }
   
   return(rates_total);
}