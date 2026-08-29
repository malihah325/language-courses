public class CourseTriggerHandler {

    public static void notifySalesTeam(List<Language_Course__c> courses) {

        CustomNotificationType notificationType = [
            SELECT Id
            FROM CustomNotificationType
            WHERE DeveloperName = 'Sales_Team_Notification'
            LIMIT 1
        ];

        List<User> salesUsers = [
            SELECT Id
            FROM User
            WHERE IsActive = true
            AND Department = 'Sales'
            System.debug('commiting');
        ];

        Set<String> recipientIds = new Set<String>();

        for (User user : salesUsers) {
            recipientIds.add(user.Id);
        }

        if (recipientIds.isEmpty()) {
            return;
        }

        for (Language_Course__c course : courses) {

            Messaging.CustomNotification notification =
                new Messaging.CustomNotification();

            notification.setTitle('Course Created or Updated');

            notification.setBody(
                'Course "' + course.Name +
                '" has been created or updated.'
            );

            notification.setNotificationTypeId(notificationType.Id);
            notification.setTargetId(course.Id);

            notification.send(recipientIds);
        }
    }
}