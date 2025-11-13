# Apoia+ Development Report

Welcome to the documentation pages of Apoia+!

This Software Development Report, tailored for LEIC-ES-2024-25 (Software Engineering class project), provides comprehensive details about _Apoia+_, from high-level vision to low-level implementation decisions. It’s organised by the following activities. 

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Project management](#Project-Management)
  * [Sprint 0](#Sprint-0)
  * [Sprint 1](#Sprint-1)
  * [Sprint 2](#Sprint-2)
  * [Sprint 3](#Sprint-3)
  * [Sprint 4](#Sprint-4)
  * [Final Release](#Final-Release)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!

* Duarte Bragança up202306024@up.pt
* Leonor Matias up202303772@up.pt
* Pedro Fernandes up202304500@up.pt
* Vasco Alves up202304912@up.pt

---
## Business Modelling

Business modeling in software development involves defining the product's vision, understanding market needs, aligning features with user expectations, and setting the groundwork for strategic planning and execution.

### Product Vision 

To empower individuals and charities to make a lasting impact by connecting them with causes they care about.

### Features and Assumptions

**Charity Discovery & Filtering**
- Browse a list of registered charities/event-organizers, each with a description of their mission.
- Filter charities by type (e.g., environment, education, healthcare, animal welfare).
- Search functionality to quickly find a specific charity/event-organizer.
- Favorite/'like' specific charities/event-organizers.
  
**Event Management & Participation**
- View upcoming charity events, with details like date, location, type and organizing entity.
- Filter events by location to find nearby opportunities.
- Manifest interest for events through 'upvotes' directly through the app.
- Event organizers can create and manage events

**Gamification & Engagement**
- Earn diverse badges for participating in events
- User profile with  badge tracking, showing engagement and user history.
- Notifications for events of favorite or nearby charities and new badges, encouraging continued participation.

**Assumptions & Dependencies**
- External Charity Database: The in-app listing of charities will rely on an external database "Base de Dados Social" by Nova School Business & Economics that provides information about charities and their associated types (e.g., environment, animal welfare, education). 

### Elevator Pitch

Our app empowers individuals to make a meaningful impact by connecting them with charities that align with their passions. Users can easily discover local events and various registered charities, while tracking their contributions to causes like animal welfare, education, and the environment. By leveraging a seamless interface, users can also earn badges for their volunteer efforts, turning their support into a rewarding experience. With a focus on community engagement and an easy to acess listing of charities and their causes, we make it simple for people to get involved and make a difference.

## Requirements

### User Stories

- As a volunteer, I want to see a list of upcoming charity events so that I can participate in causes I support.
- As a volunteer, I want to filter events by area so that I can participate in local causes.
- As a volunteer, I want to see a list of all charities along with their goals so that I can learn about different causes.
- As a volunteer, I want to filter charities by type and/or name so that I can easily find and focus on the causes I resonate with.
- As an event organizer, I want to create and list charity events with details like date, location, and cause so that volunteers can sign up.
- As an event organizer, I want to list my charity and define its goal and type so that users can understand my cause - associated with login.
- As a volunteer, I want to earn badges for participating in multiple charity events so that I feel motivated to contribute more. 

<!-- 
In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

For LEIC-ES-2024-25, the requirements will be gathered and documented as user stories. 

Please add in this section a concise summary of all the user stories.

**User stories as GitHub Project Items**
The user stories themselves should be created and described as items in your GitHub Project with the label "user story". 

A user story is a description of a desired functionality told from the perspective of the user or customer. A starting template for the description of a user story is *As a < user role >, I want < goal > so that < reason >.*

Name the item with either the full user story or a shorter name. In the “comments” field, add relevant notes, mockup images, and acceptance test scenarios, linking to the acceptance test in Gherkin when available, and finally estimate value and effort.

**INVEST in good user stories**. 
You may add more details after, but the shorter and complete, the better. In order to decide if the user story is good, please follow the [INVEST guidelines](https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/).

**User interface mockups**.
After the user story text, you should add a draft of the corresponding user interfaces, a simple mockup or draft, if applicable.

**Acceptance tests**.
For each user story you should write also the acceptance tests (textually in [Gherkin](https://cucumber.io/docs/gherkin/reference/)), i.e., a description of scenarios (situations) that will help to confirm that the system satisfies the requirements addressed by the user story.

**Value and effort**.
At the end, it is good to add a rough indication of the value of the user story to the customers (e.g. [MoSCoW](https://en.wikipedia.org/wiki/MoSCoW_method) method) and the team should add an estimation of the effort to implement it, for example, using points in a kind-of-a Fibonnacci scale (1,2,3,5,8,13,20,40, no idea).

-->

### Domain model
<p align="center" justify="center">
  <img src="https://github.com/LEIC-ES-2024-25/2LEIC10T5/blob/main/UMLS/UML%20class.png"/>
</p>

#### **User**  
- Represents a general user with attributes like email, phone number, name, and age.  
- Can modify their user ID and phone number.  

#### **Profile**  
- Represents the profile associated with a user.  
- Contains a profile picture, description, display name, and displayed badge.  
- Users can update their display name, profile picture, and badge.  

#### **Volunteer**  
- A specialized user role that allows users to like posts and charities.  
- Volunteers can only unlike events and charities they have previously liked.
- Can like charities to receive notifications.  

#### **Event Organizer**  
- A specialized user role responsible for creating and managing event posts.  
- Can create, edit, delete, and hide posts related to events they manage.  

#### **Event Post**  
- Represents an event-related post in the system.  
- Contains details like text content, images, meetup date, location, and number of interactions.  

#### **Charity**  
- Represents a charitable organization that hosts events.  
- Includes attributes like charity ID, website link, UN category, and office location.  

#### **Badge**  
- Represents achievements or recognition earned by volunteers.  
- Includes badge ID, token, and category.  

#### **Notifications**  
- Represents notifications sent to users.  
- Includes text and image content along with the number of interactions.  
- Notifications about events can only be sent to users who have liked the charity associated with the event.  

## Architecture and Design
<!--
The architecture of a software system encompasses the set of key decisions about its organization. 

A well written architecture document is brief and reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the components of the project and their interrelations. You should describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.
-->


### Logical architecture
<p align="center" justify="center">
  <img src="https://github.com/user-attachments/assets/266009db-6b25-48cc-8817-0f074c8b6741"/>
</p>
The App UI communicate with the system Logic, which if needed can access the database.

### Physical architecture
<p align="center" justify="center">
  <img src="https://github.com/user-attachments/assets/82e1d92d-35aa-46d8-8717-fb7af7887d0c"/>
</p>
The User Phone interacts with both the Apoia+ Server and Firebase. Firebase may handle real-time features (e.g., push notifications), while the Apoia+ Server manages business logic and primary data.


### Vertical prototype
<!--
To help on validating all the architectural, design and technological decisions made, we usually implement a vertical prototype, a thin vertical slice of the system integrating as much technologies we can.

In this subsection please describe which feature, or part of it, you have implemented, and how, together with a snapshot of the user interface, if applicable.

At this phase, instead of a complete user story, you can simply implement a small part of a feature that demonstrates thay you can use the technology, for example, show a screen with the app credits (name and authors).
-->

## Project management
<!--
Software project management is the art and science of planning and leading software projects, in which software projects are planned, implemented, monitored and controlled.

In the context of ESOF, we recommend each team to adopt a set of project management practices and tools capable of registering tasks, assigning tasks to team members, adding estimations to tasks, monitor tasks progress, and therefore being able to track their projects.

Common practices of managing agile software development with Scrum are: backlog management, release management, estimation, Sprint planning, Sprint development, acceptance tests, and Sprint retrospectives.

You can find below information and references related with the project management: 

* Backlog management: Product backlog and Sprint backlog in a [Github Projects board](https://github.com/orgs/FEUP-LEIC-ES-2023-24/projects/64);
* Release management: [v0](#), v1, v2, v3, ...;
* Sprint planning and retrospectives: 
  * plans: screenshots of Github Projects board at begin and end of each Sprint;
  * retrospectives: meeting notes in a document in the repository, addressing the following questions:
    * Did well: things we did well and should continue;
    * Do differently: things we should do differently and how;
    * Puzzles: things we don’t know yet if they are right or wrong… 
    * list of a few improvements to implement next Sprint;

-->

### Sprint 0

### Sprint 1
<p align="center">
  <img src="https://github.com/user-attachments/assets/f94b5d53-b19b-4578-8bae-5f680cef16b6" />
</p>

### Sprint 2
<p align="center">
  <img src="https://github.com/user-attachments/assets/33ed1b08-08ef-490e-82d1-d04ab6e34d91" />
</p>

### Sprint 3
<p align="center">
  <img src="https://github.com/user-attachments/assets/d072cb3f-5721-4233-ae81-d68b9dc8414d" />
</p>


### Sprint 4

### Final Release

## Sprint Retrospective

### Sprint 1
During this sprint, our goal was to implement key user stories for the client side of the app, but we were unable to complete all planned work due to time constraints and technical challenges, particularly around database setup. Despite this, the team made partial progress on some stories but the communication could have been better.

Next sprint, we’ll prioritize completing unfinished work, reduce scope to ensure deliverability, and hold mid-sprint check-ins to improve communication. Each team member has committed to specific improvements, such as database setup and story refinement. By applying these changes, we aim for more realistic planning and smoother execution in Sprint 2

### Sprint 2
This sprint was a particularly challenging one, as it marked the moment we realized we had hit a wall with our previous development platform, Flutterflow. Collaboration within the platform proved to be difficult, and its limited capabilities left the team feeling stuck and unsure of how to move forward.

As a result, we made the collective decision to fully refactor all in-app pages using Flutter. Although it felt like starting from scratch, this shift was a crucial step for both our morale and the future development of the app. It allowed us to regain a sense of direction and control over our work.

Through this process, we successfully rebuilt satisfying versions of all the app’s pages and implemented Firebase integration effectively. Connection between pages is still shakey, especially the login and register pages, which is something we'll work through the next sprint. This not only set a more solid foundation for future sprints but also re-energized the team with a renewed sense of purpose and technical confidence.

### Sprint 3
Sprint 3 focused on solidifying the core functionalities of our app, with particular emphasis on improving database interactions and refining key user flows. One of the major achievements this sprint was enhancing the browsing experience on the charity pages — we implemented better filtering for action areas and expanded the database with new charity instances, allowing users to explore a richer set of options.

Another significant milestone was improving the registration process. We refined the database logic so that when a new user signs up, their profile is automatically updated with the correct information and assigned the appropriate user type. This backend progress was crucial to ensuring a smoother, more reliable experience for both new and returning users. Logic for the badges was also implemented (participate in event -> Updates Profile in number of events and eventually badges).

While this sprint didn’t deliver many visible or flashy front-end updates, it laid important groundwork for the app’s stability. Overall, Sprint 3 was a foundational sprint — less exciting visually, but essential for ensuring the app’s technical robustness.
