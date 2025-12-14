from celery import Celery
from kombu import Queue,Exchange
from django.conf import settings
import os

os.environ.setdefault('DJANGO_SETTINGS_MODULE','boilerplate.settings')
app = Celery('boilerplate_celery')

app.config_from_object(f"django.conf:settings",namespace="CELERY")



#customise your task.
# app.conf.task_queues = (
#     Queue(name='accounts_tasks', exchange=Exchange('tasks'), routing_key='accounts.#'),
# )
# app.conf.task_routes = {
#     "my_task":{
#         "queue":"accounts_tasks",
#         "routing_key":"accounts.tasks"
#     },
#     "second_task":{
#         "queue":"accounts_tasks",
#         "routing_key":"accounts.second"
#     }
# }

app.autodiscover_tasks()