# Demo Dockerfile Project 🐳

โปรเจ็กต์ตัวอย่างการใช้งาน Docker และ Docker Compose สำหรับ Node.js Application พร้อม PostgreSQL Database

## ภาพรวมโปรเจ็กต์

โปรเจ็กต์นี้เป็นการสาธิตการใช้งาน Docker containerization สำหรับ:
- **Node.js HTTP Server** - เซิร์ฟเวอร์ที่รันบนพอร์ต 3000 และแสดงข้อความ "Hello Kitty 555!"
- **PostgreSQL Database** - ฐานข้อมูลสำหรับเก็บข้อมูลแอปพลิเคชัน
- **Docker Compose** - สำหรับจัดการ multi-container application

## โครงสร้างไฟล์

```
Demodockerfile/
├── docker-compose.yml    # การกำหนดค่าสำหรับ multi-container
├── Dockerfile           # คำสั่งสำหรับสร้าง Node.js image
├── index.js            # Node.js HTTP server
├── package.json        # การกำหนดค่า Node.js dependencies
├── Readme.md          # ไฟล์เอกสารนี้
└── pgdata/            # ข้อมูล PostgreSQL (สร้างขึ้นเมื่อรัน)
```

## การติดตั้งและเตรียมความพร้อม (AlmaLinux)

### 1. ติดตั้ง Git และ Nano

```bash
sudo dnf install -y git nano
```

ตรวจสอบการติดตั้ง:
```bash
git --version
nano --version
```

### 2. ติดตั้ง Docker Engine

#### 2.1 ถอนการติดตั้ง Docker เวอร์ชันเก่า (ถ้ามี)

```bash
sudo dnf remove docker \
                  docker-client \
                  docker-client-latest \
                  docker-common \
                  docker-latest \
                  docker-latest-logrotate \
                  docker-logrotate \
                  docker-engine
```

#### 2.2 ตั้งค่า Docker Repository

ติดตั้ง dnf-utils:
```bash
sudo dnf install -y dnf-utils
```

เพิ่ม Docker Repository:
```bash
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
```

#### 2.3 ติดตั้ง Docker Engine

```bash
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

#### 2.4 เริ่มการทำงานและเปิดใช้งาน Docker Service

เริ่มการทำงานของ Docker Service:
```bash
sudo systemctl start docker
```

ตั้งค่าให้ Docker เริ่มทำงานอัตโนมัติเมื่อบูตเครื่อง:
```bash
sudo systemctl enable docker
```

#### 2.5 ตรวจสอบการติดตั้ง

```bash
sudo docker run hello-world
```

### 3. ติดตั้ง Docker Compose Plugin

```bash
sudo dnf install -y docker-compose-plugin
```

ตรวจสอบการติดตั้ง:
```bash
docker compose version
```

### 4. การใช้งาน Docker โดยไม่ต้องใช้ sudo (แนะนำ)

สร้างกรุ๊ป docker (ถ้ายังไม่มี):
```bash
sudo groupadd docker
```

เพิ่ม User ปัจจุบันเข้าไปในกรุ๊ป docker:
```bash
sudo usermod -aG docker $USER
```

เปิดใช้งานการเปลี่ยนแปลง:
```bash
newgrp docker
```

## การใช้งานโปรเจ็กต์

### 1. Clone โปรเจ็กต์

```bash
git clone <repository-url>
cd Demodockerfile
```

### 2. รันโปรเจ็กต์ด้วย Docker Compose

สร้างและรัน containers:
```bash
docker compose up -d
```

ตรวจสอบสถานะ containers:
```bash
docker compose ps
```

### 3. ทดสอบแอปพลิเคชัน

เปิดเว็บเบราว์เซอร์และไปที่:
```
http://localhost:4000
```

คุณจะเห็นข้อความ "Hello Kitty 555!" แสดงขึ้นมา

### 4. การเชื่อมต่อ PostgreSQL Database

- **Host**: localhost
- **Port**: 5432
- **Database**: mydatabase
- **Username**: myuser
- **Password**: mypassword

## คำสั่งที่มีประโยชน์

### Docker Commands

สร้าง image จาก Dockerfile:
```bash
docker build -t mynodeapp:1.0 .
```

รัน container เดี่ยว:
```bash
docker run -p 4000:3000 mynodeapp:1.0
```

ดู containers ที่กำลังทำงาน:
```bash
docker ps
```

ดู log ของ container:
```bash
docker logs <container-name>
# หรือดูแบบ real-time
docker logs -f <container-name>
```

เข้าไปใน container:
```bash
docker exec -it <container-name> /bin/sh
```

### Docker Compose Commands

รัน services ทั้งหมด (background):
```bash
docker compose up -d
```

รัน services ทั้งหมด (foreground):
```bash
docker compose up
```

หยุด services:
```bash
docker compose down
```

สร้าง images ใหม่:
```bash
docker compose build
```

รัน services และสร้าง images ใหม่:
```bash
docker compose up --build
```

ดู log ของ services:
```bash
docker compose logs
# หรือดูแบบ real-time
docker compose logs -f
```

ดู log ของ service เฉพาะ:
```bash
docker compose logs nodejs
docker compose logs postgres
```

รีสตาร์ท service:
```bash
docker compose restart nodejs
```

### การจัดการข้อมูล

ลบ containers และ networks:
```bash
docker compose down
```

ลบ containers, networks และ volumes:
```bash
docker compose down -v
```

ลบ images ที่ไม่ได้ใช้งาน:
```bash
docker image prune
```

## การพัฒนาและ Debug

### 1. ดู Log แบบ Real-time

```bash
# ดู log ทั้งหมด
docker compose logs -f

# ดู log เฉพาะ Node.js
docker compose logs -f nodejs

# ดู log เฉพาะ PostgreSQL
docker compose logs -f postgres
```

### 2. เข้าไปใน Container

เข้าไปใน Node.js container:
```bash
docker compose exec nodejs /bin/sh
```

เข้าไปใน PostgreSQL container:
```bash
docker compose exec postgres psql -U myuser -d mydatabase
```

### 3. ตรวจสอบการเชื่อมต่อ Network

```bash
docker network ls
docker network inspect nodejs_network
```

## การแก้ไขปัญหาที่พบบ่อย

### 1. Port ถูกใช้งานอยู่แล้ว

```bash
# ตรวจสอบ process ที่ใช้ port
sudo netstat -tulpn | grep :4000
sudo netstat -tulpn | grep :5432

# หยุด process ที่ใช้ port (ถ้าจำเป็น)
sudo kill -9 <process-id>
```

### 2. Permission denied

```bash
# เพิ่มสิทธิ์ให้กับไฟล์
chmod +x <filename>

# หรือเพิ่ม user เข้าไปใน docker group
sudo usermod -aG docker $USER
newgrp docker
```

### 3. Container ไม่สามารถ start ได้

```bash
# ดู log เพื่อหาสาเหตุ
docker compose logs <service-name>

# รีสตาร์ท service
docker compose restart <service-name>

# หรือ build ใหม่
docker compose up --build
```

## Environment Variables

คุณสามารถปรับแต่งการตั้งค่าผ่าน environment variables ใน `docker-compose.yml`:

```yaml
environment:
  - NODE_ENV=development
  - POSTGRES_USER=myuser
  - POSTGRES_PASSWORD=mypassword
  - POSTGRES_DB=mydatabase
  - CHOKIDAR_USEPOLLING=true
```

## การใช้งานใน Production

สำหรับการใช้งานจริง แนะนำให้:

1. เปลี่ยน `NODE_ENV=production`
2. ใช้ secrets สำหรับรหัสผ่านฐานข้อมูล
3. ตั้งค่า reverse proxy (nginx)
4. ใช้ external volumes สำหรับข้อมูลฐานข้อมูล
5. ตั้งค่า health checks
6. ใช้ container orchestration (Kubernetes, Docker Swarm)

## การสนับสนุน

หากพบปัญหาหรือมีคำถาม กรุณา:
1. ตรวจสอบ log ด้วยคำสั่ง `docker compose logs`
2. ดูเอกสารการใช้งาน Docker และ Docker Compose
3. สร้าง issue ในโปรเจ็กต์นี้

---

**เวอร์ชัน**: 1.0.0  
**ผู้พัฒนา**: Docker Demo Project  
**อัปเดตล่าสุด**: กันยายน 2025