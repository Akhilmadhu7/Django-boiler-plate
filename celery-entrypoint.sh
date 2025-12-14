#!/bin/bash
# pip install --upgrade -r requirements.txt -v
# echo "started executing celery entrypoint.sh-------------------------"
# which python3
# which pip
# echo $PYTHONPATH
# python3 -c "import sys; print(sys.path)"
# pip show django
# python3 -m site
# echo "celery completed the installment of requirements.txt--------------------------"
# pip list
python3 manage.py makemigrations
python3 manage.py migrate
celery -A boilerplate worker --loglevel=INFO --concurrency=4 --queues=celery