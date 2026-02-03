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

    // Optional externals for C1
    socialMedia = softwareSystem "Social Media Platforms" "Where readers share articles." {
      tags "External"
    }

    emailDelivery = softwareSystem "Email Delivery Provider" "Delivers newsletters to subscriber inboxes." {
      tags "External"
    }

    // ---- Relationships (as described) ----

    publisher -> webapp "Drafts and publishes articles" "HTTPS"
    reader -> website "Reads, comments, subscribes" "HTTPS"

    webapp -> draftService "Save/retrieve drafts" "HTTPS"
    draftService -> draftDb "Read/write drafts" "DB"

    webapp -> publisherService "Publish article" "HTTPS"
    publisherService -> profanityService "Filter profanity" "HTTPS"
    profanityService -> profanityDb "Read/write prohibited words" "DB"
    publisherService -> articleQueue "Enqueue approved article" "Async message"

    articleService -> articleQueue "Subscribes/consumes new articles" "Async message"
    articleService -> articleDb "Read/write articles" "DB"
    website -> articleService "Fetch latest/highlighted articles" "HTTPS"

    website -> commentService "Post/retrieve comments" "HTTPS"
    commentService -> profanityService "Filter profanity" "HTTPS"
    commentService -> commentDb "Read/write comments" "DB"

    website -> subscriberService "Subscribe/unsubscribe" "HTTPS"
    subscriberService -> subscriberDb "Read/write subscribers" "DB"
    subscriberService -> subscriberQueue "Enqueue new subscriber" "Async message"

    newsletterService -> articleService "Get recent articles" "HTTPS"
    newsletterService -> subscriberService "Get active subscribers" "HTTPS"
    newsletterService -> emailDelivery "Send newsletter emails" "SMTP/API"

    website -> socialMedia "Share article links" "HTTPS"
  }

  views {
    systemContext hh c1_context {
      include publisher
      include reader
      include hh
      include socialMedia
      include emailDelivery
      autolayout lr
      title "C1 - System Context"
    }

    container hh c2_containers {
      include publisher
      include reader
      include *
      autolayout lr
      title "C2 - Containers"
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
