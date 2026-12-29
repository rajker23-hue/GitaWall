package com.gitawall.gitawall
import android.appwidget.AppWidgetManager
import android.content.Context
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
class DailyReflectionWidgetProvider : HomeWidgetProvider() {
 override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray, data: android.content.SharedPreferences) {
  for (id in ids) {
   val views = RemoteViews(context.packageName, R.layout.daily_reflection_widget)
   views.setTextViewText(R.id.widget_title, data.getString("daily_title", "Your daily reflection"))
   views.setTextViewText(R.id.widget_reflection, data.getString("daily_reflection", "Open GitaWall for today's wisdom."))
   manager.updateAppWidget(id, views)
  }
 }
}
