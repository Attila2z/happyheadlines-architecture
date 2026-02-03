!identifiers hierarchical

workspace "HappyHeadlines" "C1 (Context) and C2 (Container) diagrams" {

  model {
    publisher = person "Publisher" "Writes drafts and publishes finished articles."
    reader = person "Reader" "Reads articles, posts comments, and subscribes to the newsletter."

    hh = softwareSystem "HappyHeadlines" "Positive news website and newsletter platform." {

      webapp = container "Webapp" "Internal publisher web UI to draft and publish articles." "Web Application" {
        tags "Web"
      }

      website = container "Website" "Public reader website to browse articles, comment, and subscribe." "Web Application" {
        tags "Web"
      }

      draftService = container "DraftService" "Stores and retrieves article drafts." "Microservice" {
        tags "Service"
      }

      publisherService = container "PublisherService" "Finalises publication of articles." "Microservice" {
        tags "Service"
      }

      profanityService = container "ProfanityService" "Filters inappropriate language and manages prohibited words." "Microservice" {
        tags "Service"
      }

      articleService = container "ArticleService" "Serves published articles and reacts to new publications." "Microservice" {
        tags "Service"
      }

      commentService = container "CommentService" "Creates and retrieves comments." "Microservice" {
        tags "Service"
      }

      subscriberService = container "SubscriberService" "Manages newsletter subscriptions." "Microservice" {
        tags "Service"
      }

      newsletterService = container "NewsletterService" "Sends daily newsletters to active subscribers." "Microservice" {
        tags "Service"
      }

      draftDb = container "DraftDatabase" "Stores drafts." "Database" {
        tags "Database"
      }

      articleDb = container "ArticleDatabase" "Stores published articles." "Database" {
        tags "Database"
      }

      commentDb = container "CommentDatabase" "Stores comments." "Database" {
        tags "Database"
      }

      profanityDb = container "ProfanityDatabase" "Stores prohibited words." "Database" {
        tags "Database"
      }

      subscriberDb = container "SubscriberDatabase" "Stores subscriber data." "Database" {
        tags "Database"
      }

      articleQueue = container "ArticleQueue" "Queue for newly approved articles." "Message Queue" {
        tags "Queue"
      }

      subscriberQueue = container "SubscriberQueue" "Queue for new subscribers." "Message Queue" {
        tags "Queue"
      }
    }

    /*
      Optional externals for C1 (matches “share across social media” and “send newsletter”).
      If your teacher wants ONLY what is explicitly named as containers, keep these ONLY as software systems (external),
      or delete them entirely.
    */
    socialMedia = softwareSystem "Social Media Platforms" "Where readers share articles." {
      tags "External"
    }

    emailDelivery = softwareSystem "Email Delivery Provider" "Delivers newsletters to subscriber inboxes." {
      tags "External"
    }

    ' ---- Relationships (as described) ----

    publisher -> hh.webapp "Drafts and publishes articles" "HTTPS"
    reader -> hh.website "Reads, comments, subscribes" "HTTPS"

    hh.webapp -> hh.draftService "Save/retrieve drafts" "HTTPS"
    hh.draftService -> hh.draftDb "Read/write drafts" "DB"

    hh.webapp -> hh.publisherService "Publish article" "HTTPS"
    hh.publisherService -> hh.profanityService "Filter profanity" "HTTPS"
    hh.profanityService -> hh.profanityDb "Read/write prohibited words" "DB"
    hh.publisherService -> hh.articleQueue "Enqueue approved article" "Async message"

    hh.articleService -> hh.articleQueue "Subscribes/consumes new articles" "Async message"
    hh.articleService -> hh.articleDb "Read/write articles" "DB"
    hh.website -> hh.articleService "Fetch latest/highlighted articles" "HTTPS"

    hh.website -> hh.commentService "Post/retrieve comments" "HTTPS"
    hh.commentService -> hh.profanityService "Filter profanity" "HTTPS"
    hh.commentService -> hh.commentDb "Read/write comments" "DB"

    hh.website -> hh.subscriberService "Subscribe/unsubscribe" "HTTPS"
    hh.subscriberService -> hh.subscriberDb "Read/write subscribers" "DB"
    hh.subscriberService -> hh.subscriberQueue "Enqueue new subscriber" "Async message"

    hh.newsletterService -> hh.articleService "Get recent articles" "HTTPS"
    hh.newsletterService -> hh.subscriberService "Get active subscribers" "HTTPS"
    hh.newsletterService -> emailDelivery "Send newsletter emails" "SMTP/API"

    hh.website -> socialMedia "Share article links" "HTTPS"
  }

  views {
    systemContext hh "C1 - System Context" {
      include publisher
      include reader
      include hh
      include socialMedia
      include emailDelivery
      autolayout lr
    }

    container hh "C2 - Containers" {
      include publisher
      include reader
      include *
      autolayout lr
    }

    styles {
      element "Person" {
        shape person
      }
      element "Software System" {
        shape roundedbox
      }
      element "Container" {
        shape roundedbox
      }
      element "Database" {
        shape cylinder
      }
      element "Queue" {
        shape roundedbox
      }
      element "External" {
        opacity 60
      }
    }
  }
}
