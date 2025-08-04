workspace "PKU Calculator" "PKU Calculator Architecture" {

    !identifiers hierarchical

    model {
        u = person "User with PKU"
        ss = softwareSystem "PKU Calculator System" {
            description "Small monolith Java app"
            iface = container "Frontend interfaces" {
                wa = component "Web Application" {
                    tags "Web App"
                }
                
                ma = component "Mobile Application" {
                    tags "Mobile App"
                }
            }
            be = container "Backend" {
                diet = component "Diet Controller"
                bspot = component "Bloodspot Controller"
                auth = component "User Auth Controller"
                supp = component "Supplement Controller"
                meal = component "Meal Controller"
                email = component "Email Controller"
            }
            db = container "Database Schema" {
                tags "Database"
            }
            tags "PKU System"
        }
        
        mcEmail = softwareSystem "Sendgrid Email System"{
            tags "Sendgrid"
        }
        
        u -> ss "Gets PKU information from"
        u -> ss.iface "Tracks PKU dietary and blood spots from"
        ss.iface -> ss.be "Fetches PKU dietary and blood spot data for user from"
        
        ss.iface -> ss.be.diet "Reads and writes dietary data to"
        ss.be.meal -> ss.be.diet "Fetches dietary data from"
        ss.iface -> ss.be.bspot "Reads and writes blood spot data to"
        ss.iface -> ss.be.supp "Reads and writes supplement data to"
        ss.iface -> ss.be.meal "Reads and writes meal data to"
        ss.be.auth -> ss.be.email "Sends email to user for forgotten password/email login via URL"
        ss.be.email -> mcEmail "Request email gets sent to user"
        mcEmail -> u "User gets email about forgotten password/email login via URL"
        ss.iface -> ss.be.auth "Authenticates user against"
        
        ss.be.diet -> ss.db "Reads from and writes to"
        ss.be.supp -> ss.db "Reads from and writes to"
        ss.be.meal -> ss.db "Reads from and writes to"
        ss.be.bspot -> ss.db "Reads from and writes to"
        ss.be.auth -> ss.db "Reads from and writes to"
    }
    
    views {
        systemContext ss "Overview" {
            include *
            autolayout lr
        }
        
        container ss "PKU_Calculator_System" {
            include *
            autolayout tb
        }
        
        component ss.be "Backend_controllers" {
            include *
            autolayout tb
        }
        
        component ss.iface "Frontend_interfaces" {
            include *
            autolayout tb
        }
    
        
        styles {
            element "Element" {
                color white
            }
            
            element "Person" {
                background #116611
                shape person
            }
            
            element "PKU System" {
                background #2D882D
            }
            
            element "Container" {
                background #2D882D
            }
            
            element "Component" {
                background #6cab6c
            }
            
            element "Database" {
                shape cylinder
            }
            element "Web App" {
                shape "WebBrowser"
            }
            element "Mobile App" {
                shape "MobileDevicePortrait"
            }
            
            element "Sendgrid" {
                shape "Robot"
                background #2986cc
            }
        }
    }

}