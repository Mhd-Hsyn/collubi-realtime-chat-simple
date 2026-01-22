FROM python:3.9-slim

RUN mkdir /fastapi_chatting_service
WORKDIR /fastapi_chatting_service

COPY ./requirements.txt /fastapi_chatting_service/requirements.txt
RUN pip install --no-cache-dir --upgrade -r /fastapi_chatting_service/requirements.txt

COPY . /fastapi_chatting_service/

CMD [ "python", "main.py"]