// Style adapted from OS-2026W-Uebungsblatt-1.typ.
// Keep assets/universitaet-trier.svg next to this source.
#let blue = rgb("174b80")
#set document(title: "SA4E – Exercise 1 – Lost in Translation", author: "Peter Sturm")
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(justify: true, leading: 0.5em)
#set page(paper: "a4", margin: (top: 33mm, bottom: 22mm, x: 22mm),
  header: grid(columns: (1fr, 40mm), align: (left, right),
    [#text(fill: blue, weight: "bold")[Software Architectures for Enterprises]\ Winter semester 2026/27 · Peter Sturm],
    image("assets/universitaet-trier.svg", width: 38mm)),
  footer: context [#line(length: 100%, stroke: 0.4pt + blue)
    #v(2mm)#text(size: 8.5pt, fill: gray)[Exercise 1 · Lost in Translation #h(1fr) #counter(page).display() / #counter(page).final().first()]])
#show heading: set text(fill: blue)
#set heading(numbering: none)
#show raw.where(block: true): it => block(fill: rgb("f0f4f8"), inset: 3mm, width: 100%, breakable: false)[#text(size: 8.5pt, font: "DejaVu Sans Mono", it)]
#set table(inset: 2mm, stroke: 0.3pt + rgb("ccd5df"))
#let task(n, title) = block(above: 6mm, below: 2mm, sticky: true)[
  #text(size: 13pt, fill: blue, weight: "bold")[Task #n · #title]
]
#text(size: 23pt, fill: blue, weight: "bold")[Exercise 1]
#v(1mm)
#text(size: 15pt)[Lost in Translation]
#v(1mm)
_An Experiment in Distributed Software Architectures_
#v(4mm)
#block(fill: rgb("f0f4f8"), inset: 3mm, width: 100%)[
  *Course:* SA4E #h(1fr) *Submission deadline:* 10 January 2027
]

== 1. Motivation

The children's game known as *Stille Post* in Germany, or the *Telephone Game* in English, illustrates how information can gradually change as it passes through a sequence of participants.

In this exercise, we will implement a distributed variant of this game. Instead of whispering a sentence to another person, autonomous software services translate a text from one natural language into another using Large Language Models (LLMs).

By connecting multiple translation services and eventually translating the text back into its original language, we can observe how its meaning, structure and linguistic characteristics evolve.

However, the primary objective of this exercise is not machine translation. It is the design and implementation of loosely coupled, configurable and extensible software components that can be composed into heterogeneous distributed applications.

At the end of the exercise, we will attempt to integrate the independently developed services of all participants into one large distributed application.

== 2. Learning Objectives

After completing this exercise, you should be able to:

- Design software components with clearly defined responsibilities and interfaces.
- Apply the principles of Inversion of Control (IoC) and Dependency Injection (DI).
- Implement a lightweight mechanism for dynamic component loading and instantiation.
- Separate application logic from technology-specific implementations.
- Apply the Adapter and Proxy design patterns.
- Configure software components independently of their implementation.
- Integrate autonomous services using different communication technologies.
- Understand the role of standardized message formats in distributed applications.
- Validate both the functional correctness and architectural properties of a software system.

== 3. Application Model

The application consists of autonomous translation services. Each service receives a message containing a text in a natural language, translates the text into another natural language using an LLM, and forwards the resulting message.

A translation service repeatedly performs the following operations:

+ Wait for an incoming message.
+ Extract the text and its associated language identifier.
+ Construct an appropriate request for an LLM.
+ Submit the request and receive the translated text.
+ Construct a new message containing the translated text and its corresponding language identifier.
+ Forward the resulting message.
+ Wait for the next incoming message.

The source language is determined from the incoming message. The target language is a configuration parameter supplied at service startup.

The service must be capable of processing multiple messages during its lifetime.

Each service operates as an autonomous process and must not depend on knowledge of the internal implementation of any other service.

== 4. Message Format

All messages exchanged between translation services must be represented as UTF-8 encoded JSON documents.

The following example illustrates the required message structure:

```json
{
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "language": "en",
    "text": "The early bird catches the worm."
}
```

Every message contains the following mandatory attributes:

#table(columns: (auto, auto, 1fr),
  table.header([Attribute], [Type], [Description]),
  [`id`], [String], [A unique correlation identifier associated with the original message.],
  [`language`], [String], [A BCP 47 language identifier describing the language of the text.],
  [`text`], [String], [The natural-language text to be translated.]
)

The initial message must be assigned a unique identifier. This identifier must remain unchanged throughout the entire translation process.

After translation into German, the resulting message might look as follows:

```json
{
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "language": "de",
    "text": "Der frühe Vogel fängt den Wurm."
}
```

Notice that the language identifier and the text have changed, while the correlation identifier remains unchanged.

The message must not contain the history of previous translations or information about the subsequent services in the translation chain.

The JSON message format is independent of the communication technology used to exchange messages.

== 5. Architectural Model

The internal architecture of the translation service must distinguish between the application logic and three independently replaceable components:

#table(columns: (auto, 1fr),
  table.header([Component], [Responsibility]),
  [`InputChannel`], [Receiving messages from an external source.],
  [`OutputChannel`], [Sending messages to an external destination.],
  [`LLMProxy`], [Providing access to a Large Language Model.]
)

These names describe conceptual abstractions. You may choose appropriate names and language-specific constructs for your implementation.

The translation service must depend exclusively on these abstractions rather than their concrete implementations.

The application logic is responsible for:

- Processing incoming messages.
- Determining the source and target languages.
- Constructing translation requests.
- Interpreting LLM responses.
- Constructing outgoing messages.

Technology-specific aspects of communication and LLM access must be encapsulated within the respective component implementations.

The three components must be independently configurable and replaceable.

== 6. Tasks

#task(1, "Design the Translation Service")

Design and implement the application logic of the translation service according to the architectural model described above.

Define appropriate abstractions for receiving messages, sending messages and accessing LLMs.

The translation service must not contain technology-specific communication logic or provider-specific LLM access logic.

In particular, the translation service must not directly instantiate the concrete implementations of its dependencies.

Changing the communication technology or the LLM access mechanism must not require modifications to the translation service.

The choice of programming language is left to you.

#task(2, "Implement Dynamic Component Loading and Dependency Injection")

Implement a lightweight composition mechanism that dynamically loads, instantiates and configures the concrete implementations of the following abstractions at service startup:

- `InputChannel`
- `OutputChannel`
- `LLMProxy`

The selection and configuration of these components must be based on external configuration. The resulting component instances must be injected into the translation service.

The composition mechanism must be generic. In particular, it must not contain hard-coded knowledge of individual component implementations.

It must be possible to develop and deploy additional component implementations without modifying or recompiling the existing translation service, its composition mechanism or any previously implemented components.

Suitable implementation techniques include:

- Reflection.
- Dynamic module loading.
- Dynamically loaded shared libraries.
- Other appropriate plugin mechanisms.

The selected programming language and runtime environment must provide suitable mechanisms for satisfying these requirements.

*Restrictions*

For this exercise, the composition mechanism must be implemented by yourself. Existing Inversion of Control and Dependency Injection frameworks must not be used.

Standard language and runtime facilities, as well as libraries unrelated to dependency injection, may be used.

The implementation of a general-purpose IoC container with automatic or recursive dependency resolution is not required.

#task(3, "Implement Communication Channels")

Implement concrete input and output channel components.

Support for file-based communication is mandatory. A translation service must be capable of receiving JSON messages from files and writing resulting JSON messages to files.

Additionally, implement at least one other communication technology for both receiving and sending messages.

Possible communication technologies include, but are not limited to:

- HTTP
- TCP
- UDP
- MQTT
- AMQP
- ZeroMQ
- gRPC
- Named pipes

The input and output technologies must be independently configurable. The choice of an input technology must not impose restrictions on the choice of an output technology.

All communication components must support the message format defined in Section 4.

You are responsible for defining and documenting any additional technology-specific communication conventions required by your implementation.

#task(4, "Implement an LLM Proxy")

Design and implement a generic LLM proxy abstraction that hides the technical details of accessing a Large Language Model.

The proxy must provide an interface for submitting requests to an LLM and obtaining the corresponding responses.

The proxy must not be specifically designed for machine translation. It should be possible to reuse the proxy in applications with different functional requirements.

Possible implementations include access through:

- HTTP-based APIs.
- Local or remote LLM inference servers.
- External command-line applications.
- Embedded inference libraries.
- Remote procedure calls.
- Message-oriented middleware.

Implement at least one functional LLM proxy that provides access to an actual Large Language Model.

The choice of LLM and its provider is left to you. Both locally hosted and remotely accessible models may be used.

The concrete proxy implementation, the selected model and all relevant access parameters must be configurable at service startup.

Credentials, if required, must not be embedded in the application source code or included in submitted configuration files.

#task(5, "Implement External Configuration")

Develop a configuration mechanism that allows individual service instances to be configured independently.

At a minimum, the following properties must be configurable:

#table(columns: (auto, 1fr),
  table.header([Configuration property], [Description]),
  [Target language], [The language into which incoming texts are translated.],
  [Input component], [The concrete input channel implementation.],
  [Input parameters], [Component-specific configuration parameters.],
  [Output component], [The concrete output channel implementation.],
  [Output parameters], [Component-specific configuration parameters.],
  [LLM proxy component], [The concrete LLM proxy implementation.],
  [LLM proxy parameters], [Model and access-specific configuration parameters.]
)

The following JSON document illustrates one possible configuration:

```json
{
    "targetLanguage": "fr",
    "input": {
        "component": "FileInputChannel",
        "parameters": {
            "directory": "./input"
        }
    },
    "output": {
        "component": "MQTTOutputChannel",
        "parameters": {
            "broker": "localhost",
            "topic": "translation/stage2"
        }
    },
    "llm": {
        "component": "OllamaProxy",
        "parameters": {
            "endpoint": "http://localhost:11434",
            "model": "example-model"
        }
    }
}
```

This configuration is illustrative. Neither its structure nor the use of JSON as a configuration format is mandatory.

Component identifiers must be resolved by the generic composition mechanism rather than through implementation-specific selection logic.

It must be possible to launch multiple differently configured instances of the same service implementation without modifying or recompiling its source code.

#task(6, "Validate the Extensibility of the Architecture")

Validate the architectural properties of your implementation by developing an additional LLM proxy component.

This component, referred to as `MockLLMProxy`, must provide deterministic responses without accessing an actual LLM.

The mock component should allow the communication infrastructure and translation service to be tested independently of an external LLM.

Develop and deploy the mock component as an additional implementation of your existing LLM proxy abstraction.

Demonstrate that the component can be selected, configured and injected into the translation service solely through external configuration.

Neither the existing translation service nor the composition mechanism nor any previously implemented component may be modified or recompiled for this purpose.

Document the steps necessary to integrate the new component.

#task(7, "Construct a Distributed Translation Pipeline")

Validate the functional correctness of your implementation by constructing a distributed translation pipeline consisting of at least three independently running instances of your translation service.

The pipeline must satisfy the following requirements:

- The initial message is provided through a file.
- The final message is written to a file.
- At least three autonomous translation service instances participate in the pipeline.
- At least one inter-service connection uses a communication technology other than files.
- Each service translates the received text into a language different from its source language.
- The language of the final message is identical to the language of the initial message.
- The original correlation identifier is preserved throughout the entire pipeline.
- Actual LLMs are used for the translations.

An example translation sequence is:

#block(fill: rgb("f0f4f8"), inset: 3mm, width: 100%)[
  *Example pipeline*\
  Input file → Service 1 (en → ja) → Service 2 (ja → fr) → Service 3 (fr → en) → Output file
]

The individual services may execute on the same computer or on different computers. However, they must execute as independent processes and communicate exclusively through their configured communication channels.

Provide the configuration required to reproduce your translation pipeline.

#task(8, "Conduct a Translation Experiment")

Execute your translation pipeline using at least five different input texts.

Consider selecting texts with different linguistic characteristics, such as:

- Simple factual statements.
- Idiomatic expressions.
- Metaphors.
- Ambiguous sentences.
- Technical descriptions.
- Culturally specific expressions.
- Humorous statements.

Compare the original texts with the resulting translations.

Consider the following questions:

+ Has the original meaning been preserved?
+ Which linguistic characteristics have changed?
+ Have idiomatic expressions or cultural references been lost?
+ Have new interpretations or ambiguities been introduced?
+ Can you identify particularly interesting or unexpected transformations?

Document your observations.

A formal quantitative evaluation of translation quality is not required. The purpose of this experiment is to observe the behavior of the distributed application and to reflect on its results.

== 7. Robustness and Error Handling

A distributed application must be prepared to encounter unexpected situations.

Your implementation should provide meaningful diagnostics for at least the following conditions:

- Invalid or incomplete configuration.
- Failure to load or instantiate a configured component.
- Invalid incoming JSON messages.
- Missing mandatory message attributes.
- Communication failures.
- Failure to access the configured LLM.
- Empty or otherwise unusable LLM responses.

A failed translation must not be forwarded as a successful translation.

Sophisticated fault-tolerance mechanisms, distributed transactions, persistent message queues and automatic recovery strategies are not required at this stage.

However, the behavior of your implementation in the presence of errors must be documented.

== 8. Documentation

Provide concise documentation of your implementation.

The documentation must cover the following aspects:

=== Software Architecture

Describe the internal architecture of the translation service, including the responsibilities and relationships of its components.

Include an appropriate architectural diagram.

=== Component Composition

Explain how concrete component implementations are dynamically loaded, instantiated, configured and injected into the translation service.

Explain how additional component implementations can be integrated without modifying the existing application.

=== Communication Technologies

Describe the supported input and output channel implementations.

Document all technology-specific communication conventions necessary for another developer to exchange messages with your service.

Depending on the selected technology, these conventions may include endpoint addresses, HTTP methods, message framing, topic names, file naming conventions or message termination rules.

=== LLM Integration

Describe the implemented LLM proxy components, the supported access mechanisms and the required configuration parameters.

=== Configuration and Execution

Provide instructions for building, configuring and starting the translation service.

Document all external dependencies and provide example configuration files.

=== Validation and Experimental Results

Describe the extensibility validation, the distributed translation pipeline and the results of your translation experiments.

Include representative input and output messages.

== 9. Deliverables

Your submission must contain:

+ The complete source code of the translation service.
+ The self-developed composition mechanism.
+ All implemented input and output channel components.
+ The functional LLM proxy and the mock LLM proxy.
+ Build and execution instructions.
+ Example configuration files.
+ The configuration of the validation pipeline.
+ The documentation described in Section 8.
+ The input and output data of the translation experiments.

The submitted implementation must be reproducible using the provided documentation.

Do not include API keys, passwords or other confidential credentials in your submission.

=== Submission via GitHub

Submit your work as a *pull request* against the course repository:

#link("https://github.com/syssoft-ds/SA4E-2026W-Edition")

+ Fork the course repository and work on a separate branch in your fork.
+ Add the deliverables listed above. Choose your own project layout and build system. Keep the exercise sheet, course files and other submissions unchanged.
+ Push your branch to your fork and open a pull request against the course repository's `main` branch by *10 January 2027*. A push to your fork alone does not constitute a submission.

Use the title `Exercise 1 — <GitHub username>` and complete the pull request template. The repository's `CONTRIBUTING.md` provides step-by-step instructions. Later changes remain visible in the commit history.

You do not need to create a directory named after your GitHub username. After review, the instructor collects your submission under your username while preserving its internal structure. The pull request may then be closed with a link to the integration commit; it need not be marked as merged.

== 10. Acceptance Criteria

Your implementation must satisfy the following criteria:

#table(columns: (auto, 1fr),
  table.header([ID], [Criterion]),
  [AC-01], [The translation service operates as an autonomous process.],
  [AC-02], [Messages conform to the specified UTF-8 JSON format.],
  [AC-03], [The source language is determined from the incoming message.],
  [AC-04], [The target language is externally configurable.],
  [AC-05], [Application logic is independent of concrete communication technologies.],
  [AC-06], [Application logic is independent of concrete LLM providers.],
  [AC-07], [Concrete components are dynamically loaded and instantiated at startup.],
  [AC-08], [Component instances are injected into the translation service.],
  [AC-09], [The composition mechanism contains no implementation-specific selection logic.],
  [AC-10], [No existing IoC or DI framework is used.],
  [AC-11], [File-based input and output are supported.],
  [AC-12], [At least one additional communication technology is supported for input and output.],
  [AC-13], [Input and output technologies can be independently configured.],
  [AC-14], [At least one functional LLM proxy is implemented.],
  [AC-15], [A deterministic mock LLM proxy is implemented.],
  [AC-16], [Additional components can be integrated without modifying or recompiling existing components or the composition mechanism.],
  [AC-17], [A pipeline of at least three independent service processes uses actual LLMs.],
  [AC-18], [The pipeline starts and ends with files and includes a non-file inter-service connection.],
  [AC-19], [Each stage changes the language; the final language matches the initial language.],
  [AC-20], [The correlation identifier is preserved throughout the pipeline.],
  [AC-21], [At least five different input texts are evaluated and the observations are documented.],
  [AC-22], [Error behavior, configuration and reproduction instructions are documented.]
)

== 11. Outlook — The Grand Finale

After all participants have successfully implemented and validated their individual translation services, we will attempt to integrate the independently developed implementations into one large distributed application.

Every participant's service will become part of a common translation pipeline.

Will our services interoperate without modifications? How will we integrate different communication technologies? And what will remain of the original text after it has travelled through the entire system?

We will find out together.
