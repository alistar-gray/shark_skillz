import express from "express";
import axios from "axios";
import { createServer } from "https";
import { Server } from "socket.io";
import Redis from "ioredis";
import dotenv from "dotenv";
import { certificateInfo } from "./certificate.js";

dotenv.config();

const app = express();

const sslOptions = {
    key: certificateInfo.key,
    cert: certificateInfo.cert,
};

const httpsServer = createServer(sslOptions, app);

const io = new Server(httpsServer);

const redisPort = process.env.REDIS_PORT || "6379";
const redisHost = process.env.REDIS_HOST || "127.0.0.1";
const redisPassword = process.env.REDIS_PASSWORD || "";

const redis = new Redis({
    host: redisHost,
    port: redisPort,
    password: redisPassword,
});

redis.psubscribe("*", (err, count) => {
    if (err) {
        console.error("Redis subscription error:", err);
    } else {
        console.log(`Subscribed to ${count} Redis channels.`);
    }
});

redis.on("pmessage", (subscribed, channel, message) => {
    console.log(channel, message);
    message = JSON.parse(message);
    io.emit(channel, message.data);
});

io.on("connection", (socket) => {
    console.log("Socket connected:", socket.id);

    socket.on("typing", (data) => {
        socket.broadcast.emit(`typing-${data.conversation_id}`, data);
    });

    const header = socket?.handshake?.auth;
    const userId = header?.user_id;
    if (userId) {
        axios
            .post(`${process.env.NODE_BASE_URL}user-status`, {
                user_id: userId,
                user_status: true,
            })
            .then((response) => {
                socket.broadcast.emit("user-connected", response.data);
                console.log("User status updated for user ID:", userId);
            })
            .catch((error) => {
                console.error("Failed to update user status:", error);
            });
    }

    socket.on("disconnect", () => {
        if (userId) {
            axios
                .post(`${process.env.NODE_BASE_URL}user-status`, {
                    user_id: userId,
                    user_status: false,
                })
                .then((response) => {
                    socket.broadcast.emit("user-dis-connected", response.data);
                    console.log("User status updated for user ID:", userId);
                })
                .catch((error) => {
                    console.error("Failed to update user status:", error);
                });
        }

        console.log("Socket disconnected:", socket.id);
    });
});

const PORT = process.env.PORT || 9010;
httpsServer.listen(PORT, () => {
    console.log(`WebSocket server is running securely on https://sharskillz.com:${PORT}`);
});
