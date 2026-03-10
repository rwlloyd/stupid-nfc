from smartcard.System import readers
from smartcard.util import toHexString
from smartcard.Exceptions import NoCardException
import time

def wait_for_reader():
    while True:
        r = readers()
        if r:
            return r[0]
        print("Waiting for NFC reader...")
        time.sleep(1)

reader = wait_for_reader()
print("Using:", reader)

last_uid = None

while True:
    try:
        connection = reader.createConnection()
        connection.connect()

        GET_UID = [0xFF, 0xCA, 0x00, 0x00, 0x00]
        data, sw1, sw2 = connection.transmit(GET_UID)

        if sw1 == 0x90:
            uid = toHexString(data)
            if uid != last_uid:
                print("Detected UID:", uid)
                last_uid = uid

        time.sleep(0.5)

    except NoCardException:
        if last_uid is not None:
            print("Tag removed")
            last_uid = None
        time.sleep(0.2)

    except Exception as e:
        print("Error:", e)
        time.sleep(1)