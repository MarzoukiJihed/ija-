package com.example.event_plateforme_backend.message;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface MessageRepository extends JpaRepository<Message, Long> {

    // fetching messages queries
    List<Message> findAllByChatIdOrderByCreatedAtDesc(String chatId);

    // update messages queries
    @Modifying
    @Query("UPDATE Message m SET m.state = :state WHERE m.chat.id = :chat_id")
    void updateMessagesStateByChatId(String chat_id, MessageState state);


}
