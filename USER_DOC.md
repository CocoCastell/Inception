# User Documentation

This document explains how to use the project as an end user or administrator:
what services are provided, how to start and stop the system, how to access the
website and administration interface.

---

## 1. Overview of the Services

The project runs as a stack of services managed by Docker.

Typical services include:

- **Web Application**
  - The main website accessible to end users
- **Administration Panel**
  - Interface reserved for administrators
- **Database**
  - Stores application data (users, content, settings, etc.)
- **Supporting Services**
  - Examples: cache, background workers, API services

All services run automatically together when the project is started.

---

## 2. How to :

### 2.1 Start/Stop the project

From the project directory, run:
`make`

To stop, run
`make down`

### 2.2 Access the website and the administration panel.

To access the website, open your navigator and write this url:
`https://cochatel.42.fr`

To access the administration panel:
`https://cochatel.42.fr/wp-admin`

### 2.3 Check that the services are running correctly

Run
`docker ps`
If "Running" appears, the services is working correctly. If "Exited" or "Restarting" indefinitly appears, it has an error. 

### 2.4 Locate and manage credentials

The credentials are in the .env file in the 'srcs' repertory.

Run
```cd srcs
vi .env
```

and put your own credentials value.

For more informations on the services provided by the stack, you can check the docker-compose file and the Dockerfile of each container
