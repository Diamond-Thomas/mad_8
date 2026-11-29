### How does the “navigation stack” metaphor describe what happens in memory when a user navigates to DockingBay and then taps “Return”?

A navigation stack uses LIFO (last-in, first-out) so when you push to a stack in adds it on to the top of the stack and when you pop it take the last item you pushed onto the stack off of the stack. this is kind of like how a back button or a stack of pancakes would be like.

### Why is ListView.builder preferred over putting a collection of widgets directly inside a basic ListView(children: [...]) or Column? Explain how data is physically transferred from PlanetCatalog to PlanetDetail.

ListView.builder is preferred over putting a collection of widgets directly inside a basic ListView(children: [...]) or Column because the latter options load all of them at once and can cause lag if the RAM is overloaded while ListView.builder only loads what is on the current page. I use final planet = PlanetCatalog.planets[index]; so that when the planet catalog taps it gets the planet that matches the index of wherever it tapped.

### Explain the flow of data in this “round-trip” navigation. How does MissionControl know when the user has returned from PlanetDetail, and how is the specific return value captured?

so first, the earlier code is stil the same where the planet details are displayed based on the row you press but now MissionControl waits until PlanetDetail is popped using async and await and then the code after the await line runs.

### Contrast imperative navigation (Navigator.push) with declarative routing (context.go and GoRouter). How does modeling routes as URLs (such as /planet/:id) make mobile applications more versatile (e.g., for deep linking or web deployment)?
 .push stacks stacks and unstacks pages step by step while .go uses a url to go to a specific route and build the page attached to that route. One of the ways it url would be useful would be to keep track of the page your on. without multiple urls when you reload a browser it goes to the default home page. if you were to keep pushing and the url didn't change the browser would have no way to remember what page your on after reloading but with urls the page infomation is linked to the url so you would be able to use the url to get back to your exact page.

### What bugs or unexpected behaviors did you uncover during manual testing? If you consulted an AI tutor, what suggestions did it offer regarding your routing or async handling, and what did you decide to implement or reject?

PROBLEMS - the only problem I have run into was that my url isn't updating when trying to go to a planet. It still works when manually inputing it but pressing the buttons do not work and I went through copilot to try and troubleshoot for phase 5 but so far the solutions they are giving aren't working.
