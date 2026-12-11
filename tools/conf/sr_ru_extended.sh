CONFNAME="sr_ru_extended.conf"

{
  echo "# Собственные правила маршрутизации"
  echo "[Rule]"
  echo ""
  echo ""
  echo ""
} > conf/${CONFNAME}

sed -i "1s/^/# @misha-tgshv, built on $(TZ=Europe/Moscow date)\n/" conf/${CONFNAME}
