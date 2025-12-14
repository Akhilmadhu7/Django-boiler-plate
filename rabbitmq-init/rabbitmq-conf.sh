#!/bin/bash

#add the virtual host
rabbitmqctl add_vhost pdf_generator_host

# Set permissions for the user on the virtual host
rabbitmqctl set_permissions -p myvhost myuser ".*" ".*" ".*"