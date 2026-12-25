INSERT INTO "ThePowerOfFriendship".gender VALUES ('1', 'М');
INSERT INTO "ThePowerOfFriendship".gender VALUES ('2', 'Ж');

INSERT INTO "ThePowerOfFriendship".application_status VALUES ('1', 'На рассмотрении');
INSERT INTO "ThePowerOfFriendship".application_status VALUES ('2', 'Согласована');
INSERT INTO "ThePowerOfFriendship".application_status VALUES ('3', 'Отклонена');

INSERT INTO "ThePowerOfFriendship".event_category VALUES ('001', 'Поход выходного дня');
INSERT INTO "ThePowerOfFriendship".event_category VALUES ('002', 'Слет');
INSERT INTO "ThePowerOfFriendship".event_category VALUES ('003', 'Сплав');
INSERT INTO "ThePowerOfFriendship".event_category VALUES ('004', 'Городской лагерь');
INSERT INTO "ThePowerOfFriendship".event_category VALUES ('005', 'Семейный выезд');

INSERT INTO "ThePowerOfFriendship"."user" VALUES ('0000001', 'Иванов', 'Иван', 'Иванович', '+7 (900) 111-22-33', 'ivanov@mail.ru', '+7 (900) 111-22-44', true);
INSERT INTO "ThePowerOfFriendship"."user" VALUES ('0000002', 'Петров', 'Алексей', 'Сергеевич', '+7 (900) 222-33-44', 'petrov@mail.ru', '+7 (900) 222-33-55', true);
INSERT INTO "ThePowerOfFriendship"."user" VALUES ('0000004', 'Кузнецова', 'Ольга', 'Дмитриевна', '+7 (900) 444-55-66', 'olga@mail.ru', '+7 (900) 444-55-77', true);
INSERT INTO "ThePowerOfFriendship"."user" VALUES ('0000005', 'Соколов', 'Дмитрий', 'Андреевич', '+7 (900) 555-66-77', 'dmitry@mail.ru', '+7 (900) 555-66-88', true);
INSERT INTO "ThePowerOfFriendship"."user" VALUES ('0000003', 'Смирнова', 'Мария', 'Александровна', '+7 (900) 333-44-55', 'smirnova@mail.ru', '+7 (900) 333-44-66', true);

INSERT INTO "ThePowerOfFriendship".administrator VALUES ('00001', '0000005');

INSERT INTO "ThePowerOfFriendship".mentor VALUES ('00001', '0000002');
INSERT INTO "ThePowerOfFriendship".mentor VALUES ('00002', '0000004');

INSERT INTO "ThePowerOfFriendship".squad VALUES ('00001', 'Соколы', '00001');
INSERT INTO "ThePowerOfFriendship".squad VALUES ('00002', 'Орлята', '00002');

INSERT INTO "ThePowerOfFriendship".squad_application VALUES ('00001', '0000001', '00001', '2', '2026-05-01', '2026-05-03');
INSERT INTO "ThePowerOfFriendship".squad_application VALUES ('00002', '0000004', '00002', '1', '2026-05-10', NULL);

INSERT INTO "ThePowerOfFriendship".child VALUES ('0000001', '0000001', 'Иванов', 'Пётр', 'Иванович', '2012-05-14', '1', 'II-АК 123456', '1234567890123456', true, '00001');
INSERT INTO "ThePowerOfFriendship".child VALUES ('0000002', '0000001', 'Иванова', 'Анна', 'Ивановна', '2014-08-22', '2', 'II-АК 654321', '9876543210987654', false, '00002');
INSERT INTO "ThePowerOfFriendship".child VALUES ('0000003', '0000003', 'Смирнов', 'Артём', 'Алексеевич', '2011-11-03', '1', 'II-АК 987654', '1122334455667788', true, '00001');
INSERT INTO "ThePowerOfFriendship".child VALUES ('0000004', '0000004', 'Кузнецов', 'Максим', 'Дмитриевич', '2013-02-17', '1', 'II-АК 456789', '5566778899001122', true, '00002');

INSERT INTO "ThePowerOfFriendship".event VALUES ('00001', 'Поход выходного дня на Сосновый бор', '001', '00001', 10, 16, '2027-06-13 09:00:00', '2027-06-13 18:00:00');
INSERT INTO "ThePowerOfFriendship".event VALUES ('00002', 'Летний слет отрядов', '002', '00002', 12, 17, '2027-07-05 10:00:00', '2027-07-07 16:00:00');
INSERT INTO "ThePowerOfFriendship".event VALUES ('00003', 'Сплав по реке Кама', '003', '00002', 14, 18, '2027-08-10 08:00:00', '2027-08-12 19:00:00');

INSERT INTO "ThePowerOfFriendship".event_application VALUES ('00001', '0000001', '00001', '2', '2026-05-20', '2026-05-22');
INSERT INTO "ThePowerOfFriendship".event_application VALUES ('00002', '0000002', '00002', '1', '2026-05-25', NULL);

INSERT INTO "ThePowerOfFriendship".child_event_participation VALUES ('00001', '0000001');
INSERT INTO "ThePowerOfFriendship".child_event_participation VALUES ('00001', '0000003');
INSERT INTO "ThePowerOfFriendship".child_event_participation VALUES ('00002', '0000002');

INSERT INTO "ThePowerOfFriendship".hike VALUES ('00001', '00001', '00001', '2027-06-13 09:00:00', '2027-06-13 18:00:00');
INSERT INTO "ThePowerOfFriendship".hike VALUES ('00002', '00002', '00003', '2027-06-14 10:00:00', '2027-06-14 15:00:00');

INSERT INTO "ThePowerOfFriendship".location VALUES ('00001', 'Лесопарк "Сосновый бор"', '58.010374', '56.229445');
INSERT INTO "ThePowerOfFriendship".location VALUES ('00002', 'Река Кама, пристань "Ласьва"', '58.016540', '56.286150');
INSERT INTO "ThePowerOfFriendship".location VALUES ('00003', 'Парк Горького', '58.008120', '56.235670');

INSERT INTO "ThePowerOfFriendship".mentor_event_participation VALUES ('00001', '00001');
INSERT INTO "ThePowerOfFriendship".mentor_event_participation VALUES ('00002', '00001');
INSERT INTO "ThePowerOfFriendship".mentor_event_participation VALUES ('00002', '00002');