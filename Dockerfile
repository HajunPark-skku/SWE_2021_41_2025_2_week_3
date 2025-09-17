FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "def sum_of_squares(n:int)->int:\n    total=0\n    while n>0:\n        digit=n%10\n        total+=digit*digit\n        n//=10\n    return total\n\ndef isHappy(n:int)->bool:\n    seen=set()\n    while True:\n        if n==1:\n            return True\n        if n in seen:\n            return False\n        seen.add(n)\n        n=sum_of_squares(n)\n    return n==1\n\nprint(isHappy(19))\nprint(isHappy(2))"]