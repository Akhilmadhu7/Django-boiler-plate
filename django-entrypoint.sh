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
python3 manage.py runserver 0.0.0.0:8000