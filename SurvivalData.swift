import Foundation

struct SurvivalData {
    static let categories: [Category] = [
        firstTenMinutes,
        shelterAndWarmth,
        waterCategory,
        signalingAndRescue,
        firstAidBasics,
        weatherSafety,
        wildlifeAndInsects,
        navigationWithoutMaps,
        fireSafety,
        foodPriorities,
        mentalResilience,
        nightSafety
    ]

    // MARK: - First 10 Minutes
    static let firstTenMinutes = Category(
        title: "First 10 Minutes",
        systemImage: "clock.badge.exclamationmark",
        description: "What to do immediately when you realize you're lost. Stay calm and follow the STOP method.",
        topics: [
            Topic(
                title: "The STOP Method",
                summary: "A proven technique to prevent panic and make good decisions when lost.",
                tags: ["panic", "calm", "first steps", "lost", "thinking"],
                sections: [
                    Section(heading: "S - Stop", body: [
                        "The moment you realize you're lost, stop moving immediately.",
                        "Sit down if possible. This prevents you from getting more lost.",
                        "Take several slow, deep breaths. Inhale for 4 counts, hold for 4, exhale for 4.",
                        "Resist the urge to keep walking 'just a little further' - this often makes things worse."
                    ]),
                    Section(heading: "T - Think", body: [
                        "When did you last know where you were?",
                        "What landmarks do you remember passing?",
                        "Did you tell anyone where you were going?",
                        "What resources do you have with you right now?"
                    ]),
                    Section(heading: "O - Observe", body: [
                        "Look around carefully at your surroundings.",
                        "Note any landmarks: distinctive trees, rock formations, water features.",
                        "Check the position of the sun to estimate time of day.",
                        "Listen for sounds: roads, water, people, aircraft."
                    ]),
                    Section(heading: "P - Plan", body: [
                        "Based on your observations, make a simple plan.",
                        "If it's getting dark, your plan should be to shelter in place.",
                        "If you have several hours of daylight and clear landmarks, you might carefully backtrack.",
                        "When in doubt, stay put. Rescuers will find you faster if you're not moving."
                    ])
                ]
            ),
            Topic(
                title: "Assess Your Situation",
                summary: "Take inventory of your resources, injuries, and immediate needs.",
                tags: ["inventory", "assessment", "injuries", "resources", "planning"],
                sections: [
                    Section(heading: "Check Yourself for Injuries", body: [
                        "Do a head-to-toe self-check. Start with your head and work down.",
                        "Check for cuts, bruises, or areas that hurt when touched.",
                        "Can you move all your limbs without severe pain?",
                        "Are you bleeding anywhere? If so, address this first."
                    ], warning: "If you have a serious injury, your priority is treating it and staying put for rescue."),
                    Section(heading: "Inventory Your Resources", body: [
                        "Empty your pockets and bag completely.",
                        "Group items by use: fire-starting, shelter, signaling, food/water, tools.",
                        "Don't overlook everyday items - a credit card can scrape bark, shoelaces can be cordage.",
                        "Keep everything organized and in one place so nothing gets lost."
                    ]),
                    Section(heading: "Assess Immediate Needs", body: [
                        "The survival priority order is: Safety, Shelter, Water, Fire, Food.",
                        "In extreme cold or wet conditions, shelter is your first priority.",
                        "In extreme heat, shade and water become most urgent.",
                        "If rescue is likely within 24-48 hours, focus on shelter and signaling rather than food."
                    ])
                ]
            ),
            Topic(
                title: "Why Staying Put Saves Lives",
                summary: "Understanding why remaining in place is usually your best survival strategy.",
                tags: ["stay put", "rescue", "visibility", "strategy", "waiting"],
                sections: [
                    Section(heading: "Rescuers Start Where You Were Last Seen", body: [
                        "Search teams begin at your last known location.",
                        "If you keep moving, you may be walking away from rescuers.",
                        "Every mile you travel expands the search area exponentially.",
                        "A stationary target is much easier to find than a moving one."
                    ]),
                    Section(heading: "Moving Wastes Critical Energy", body: [
                        "Walking in unfamiliar terrain is exhausting and dangerous.",
                        "You use more water and calories when moving.",
                        "Risk of injury increases when you're tired and stressed.",
                        "Save your energy for survival tasks at your location."
                    ]),
                    Section(heading: "When Moving Might Be Necessary", body: [
                        "Your current location is dangerous (flooding, unstable ground, severe exposure).",
                        "You can clearly see safety and can reach it in under an hour.",
                        "No one knows where you are and rescue is unlikely.",
                        "You have adequate supplies and a clear route to follow."
                    ], warning: "Moving should be a last resort. Most lost hikers who perish do so while trying to walk out."),
                    Section(heading: "If You Must Move", body: [
                        "Leave clear signs of your direction: arrows on ground, stacked rocks, broken branches.",
                        "Travel only during daylight hours.",
                        "Follow water downstream - it often leads to civilization.",
                        "Stay on ridgelines when possible for visibility and easier terrain."
                    ])
                ]
            )
        ]
    )

    // MARK: - Shelter & Warmth
    static let shelterAndWarmth = Category(
        title: "Shelter & Warmth",
        systemImage: "house.lodge",
        description: "Protect yourself from the elements. In survival situations, exposure kills faster than hunger or thirst.",
        topics: [
            Topic(
                title: "Finding Natural Shelter",
                summary: "Use existing natural features to protect yourself quickly with minimal energy expenditure.",
                tags: ["natural shelter", "caves", "trees", "quick shelter", "protection"],
                sections: [
                    Section(heading: "Rock Overhangs and Shallow Caves", body: [
                        "Look for overhanging rock formations that provide a roof.",
                        "Ensure the overhang is stable with no loose rocks above.",
                        "Check for signs of animal habitation before settling in.",
                        "The opening should face away from prevailing wind if possible."
                    ], warning: "Never shelter deep in caves. You may encounter wildlife, get lost, or face oxygen issues."),
                    Section(heading: "Fallen Trees", body: [
                        "A large fallen tree with space underneath can provide quick shelter.",
                        "Prop branches against the trunk to create walls.",
                        "Fill gaps with leaves, moss, and smaller branches.",
                        "The tree trunk blocks wind and provides structure."
                    ]),
                    Section(heading: "Dense Evergreen Trees", body: [
                        "The space under large evergreen trees is often naturally sheltered.",
                        "Snow and rain are partially blocked by dense branches above.",
                        "Dig out a space in the needle bed if needed.",
                        "These 'tree wells' provide quick protection but watch for widow makers (dead branches above)."
                    ]),
                    Section(heading: "What to Avoid", body: [
                        "Do not shelter in dry creek beds - flash floods can occur without warning.",
                        "Avoid hilltops and ridges - exposure to wind and lightning.",
                        "Stay away from single tall trees in open areas (lightning risk).",
                        "Don't shelter under dead or dying trees (falling hazard)."
                    ])
                ]
            ),
            Topic(
                title: "Building a Debris Hut",
                summary: "A simple shelter that can be built without tools and provides excellent insulation.",
                tags: ["debris hut", "building", "insulation", "construction", "warmth"],
                sections: [
                    Section(heading: "Basic Structure", body: [
                        "Find a ridgepole - a sturdy branch about 9-12 feet long.",
                        "Prop one end on a stump, rock, or in a tree fork about 3 feet high.",
                        "The other end rests on the ground - this is your entrance.",
                        "The pole should be long enough to lie under with your feet toward the raised end."
                    ]),
                    Section(heading: "Building the Ribs", body: [
                        "Lean sturdy sticks against both sides of the ridgepole.",
                        "Space them about 6-8 inches apart along the entire length.",
                        "These create the skeleton that holds debris.",
                        "Make sure they're angled steeply enough to shed rain."
                    ]),
                    Section(heading: "Adding Debris Layers", body: [
                        "Pile leaves, grass, ferns, and small branches over the ribs.",
                        "Start at the bottom and work up (like roofing shingles).",
                        "The debris layer should be 2-3 feet thick for good insulation.",
                        "More is better - you can never have too much insulation."
                    ]),
                    Section(heading: "Inside Bedding", body: [
                        "Fill the interior floor with at least 6 inches of dry leaves or grass.",
                        "This insulates you from the cold ground - critical for warmth.",
                        "The cold ground can suck heat from your body rapidly.",
                        "Gather more bedding than you think you need."
                    ])
                ]
            ),
            Topic(
                title: "Staying Warm Without Fire",
                summary: "Techniques to preserve body heat when you cannot build a fire.",
                tags: ["warmth", "hypothermia", "body heat", "insulation", "cold"],
                sections: [
                    Section(heading: "Insulation Principles", body: [
                        "Dead air space is your best insulator - trap air in layers.",
                        "Stuff dry leaves, grass, or newspaper inside your clothing.",
                        "Wear a hat - you lose significant heat through your head.",
                        "Keep clothing dry - wet clothing loses nearly all insulating value."
                    ], warning: "Hypothermia can occur in temperatures as warm as 50°F (10°C) if you're wet or exhausted."),
                    Section(heading: "The Survival Burrito", body: [
                        "Pile leaves or grass in a long mound on the ground.",
                        "Lie down and pull leaves over yourself like a blanket.",
                        "Cover yourself completely, including your head, leaving a breathing hole.",
                        "This can add 15-20 degrees of warmth."
                    ]),
                    Section(heading: "Exercise and Movement", body: [
                        "If you're getting dangerously cold, do exercises in place.",
                        "Jumping jacks, squats, and arm circles generate heat.",
                        "Stop before you start sweating - sweat will make you colder.",
                        "Tense and relax muscle groups to generate warmth without moving."
                    ]),
                    Section(heading: "Avoid Heat Loss", body: [
                        "Never sit or lie directly on cold ground - use insulation.",
                        "Block wind at all costs - wind chill is deadly.",
                        "Stay dry - change out of wet clothes if you have options.",
                        "Curl up in fetal position to minimize exposed surface area."
                    ])
                ]
            ),
            Topic(
                title: "Emergency Shelter Materials",
                summary: "Using everyday items and found materials to create shelter.",
                tags: ["materials", "tarps", "plastic", "improvised", "emergency"],
                sections: [
                    Section(heading: "Using a Tarp or Plastic Sheet", body: [
                        "A simple lean-to: tie rope between two trees and drape tarp over.",
                        "Anchor the bottom with rocks or stakes.",
                        "Angle away from prevailing wind.",
                        "Even a garbage bag can be used as emergency rain protection."
                    ]),
                    Section(heading: "Emergency Space Blankets", body: [
                        "Wrap around yourself, shiny side in, to retain body heat.",
                        "Can be used as a roof for a small shelter.",
                        "The reflective surface is excellent for signaling.",
                        "Handle carefully - they tear easily."
                    ]),
                    Section(heading: "Natural Cordage", body: [
                        "Inner bark of many trees can be peeled in strips and braided.",
                        "Long grass can be twisted into rope.",
                        "Roots of some trees are naturally rope-like.",
                        "These take time but work when you have no other cordage."
                    ])
                ]
            )
        ]
    )

    // MARK: - Water
    static let waterCategory = Category(
        title: "Water",
        systemImage: "drop.fill",
        description: "Finding and purifying water is critical. You can survive only about 3 days without water.",
        topics: [
            Topic(
                title: "Finding Water Sources",
                summary: "How to locate water in the wilderness when you have none.",
                tags: ["water sources", "streams", "collecting", "finding water", "dehydration"],
                sections: [
                    Section(heading: "Follow the Terrain", body: [
                        "Water flows downhill - head to low points and valleys.",
                        "Green vegetation in dry areas often indicates underground water.",
                        "Animal trails frequently lead to water sources.",
                        "Listen carefully - you may hear flowing water before you see it."
                    ]),
                    Section(heading: "Morning Dew Collection", body: [
                        "Tie absorbent cloth around your ankles and walk through wet grass at dawn.",
                        "Wring out the cloth into a container periodically.",
                        "This can yield surprising amounts of clean water.",
                        "Works best in meadows and grassy areas."
                    ]),
                    Section(heading: "Rain Collection", body: [
                        "Set out any containers to catch rain.",
                        "Spread a tarp or plastic sheet angled into a container.",
                        "Rainwater is generally safe to drink without treatment.",
                        "Even small amounts help - every bit counts."
                    ]),
                    Section(heading: "Signs of Water", body: [
                        "Bees and most flies stay within a few miles of water.",
                        "Birds flying in a direct line in the morning often head to water.",
                        "Lush, green plants in an otherwise dry area suggest water below.",
                        "Dried creek beds may have water if you dig in the lowest point."
                    ])
                ]
            ),
            Topic(
                title: "Water Purification Methods",
                summary: "All natural water should be purified. These methods kill harmful pathogens.",
                tags: ["purification", "boiling", "filtering", "pathogens", "safe drinking"],
                sections: [
                    Section(heading: "Boiling - The Gold Standard", body: [
                        "Bring water to a rolling boil for at least 1 minute.",
                        "At altitudes above 6,500 feet, boil for 3 minutes.",
                        "Let water cool before drinking.",
                        "Boiling kills bacteria, viruses, and parasites."
                    ], warning: "Boiling does NOT remove chemical contaminants. Avoid water near industrial areas or obviously polluted sources."),
                    Section(heading: "Solar Disinfection (SODIS)", body: [
                        "Fill a clear plastic bottle with water.",
                        "Lay it in direct sunlight for at least 6 hours (or 2 days if cloudy).",
                        "UV rays kill most pathogens.",
                        "Works best with bottles 2 liters or smaller."
                    ]),
                    Section(heading: "Basic Filtering", body: [
                        "Filtering removes sediment but does NOT kill pathogens.",
                        "Layer sand, charcoal (from your fire), and gravel in a container with holes.",
                        "Pour water through slowly.",
                        "You must still boil or disinfect filtered water."
                    ]),
                    Section(heading: "Water Priority List", body: [
                        "Best: Rainwater, melted snow/ice (not sea ice)",
                        "Good with treatment: Clear running streams, springs",
                        "Acceptable with treatment: Still water, ponds (filter first)",
                        "Avoid: Water with obvious contamination, strange colors or odors"
                    ], warning: "Never drink untreated water unless you're facing immediate death from dehydration. Waterborne illness can incapacitate you within hours.")
                ]
            ),
            Topic(
                title: "Signs of Dehydration",
                summary: "Recognize dehydration early so you can take action.",
                tags: ["dehydration", "symptoms", "thirst", "health", "emergency"],
                sections: [
                    Section(heading: "Early Warning Signs", body: [
                        "Thirst (though by this point you're already dehydrated)",
                        "Dark yellow urine",
                        "Decreased urine output",
                        "Dry mouth and lips",
                        "Mild headache"
                    ]),
                    Section(heading: "Moderate Dehydration", body: [
                        "Very dark urine or no urination",
                        "Dizziness or lightheadedness",
                        "Rapid heartbeat",
                        "Fatigue and weakness",
                        "Confusion or irritability"
                    ], warning: "Moderate dehydration significantly impairs your judgment and physical ability. Finding water becomes your top priority."),
                    Section(heading: "Conserving Water You Have", body: [
                        "Minimize activity during the hottest parts of the day.",
                        "Stay in shade when possible.",
                        "Breathe through your nose - mouth breathing loses more moisture.",
                        "Don't eat if you have no water - digestion requires water.",
                        "Never ration water - drink when you're thirsty."
                    ])
                ]
            )
        ]
    )

    // MARK: - Signaling & Rescue
    static let signalingAndRescue = Category(
        title: "Signaling & Rescue",
        systemImage: "light.beacon.max",
        description: "Making yourself visible and audible to search parties dramatically increases your chances of rescue.",
        topics: [
            Topic(
                title: "Visual Signals",
                summary: "Methods to attract attention using sight.",
                tags: ["signals", "mirror", "fire", "smoke", "bright colors"],
                sections: [
                    Section(heading: "Signal Mirror", body: [
                        "Any reflective surface can be used - mirror, phone screen, metal.",
                        "Hold the reflector near your eye and extend your other hand toward the target.",
                        "Tilt the mirror to make the reflection hit your extended hand.",
                        "Move the reflection across the target (aircraft, rescuers).",
                        "A signal mirror flash can be seen for miles."
                    ]),
                    Section(heading: "Signal Fires and Smoke", body: [
                        "Three fires in a triangle is an international distress signal.",
                        "Space fires about 100 feet apart if possible.",
                        "Add green vegetation to create white smoke (visible against dark backgrounds).",
                        "Add rubber, plastic, or oil to create black smoke (visible against snow or sand)."
                    ], warning: "Be extremely careful with signal fires. Never leave them unattended and always have water or dirt nearby to control them."),
                    Section(heading: "Ground-to-Air Signals", body: [
                        "Create large symbols visible from aircraft using rocks, logs, or trampled vegetation.",
                        "Standard symbols: V = need assistance, X = need medical help, arrow = traveling this direction",
                        "Make signals at least 10 feet long and 3 feet wide minimum.",
                        "Choose contrasting colors - dark materials on light ground or vice versa."
                    ]),
                    Section(heading: "Using Bright Colors", body: [
                        "Hang brightly colored clothing or gear in visible locations.",
                        "Orange, red, and yellow stand out in most environments.",
                        "Spread items out rather than bunching them together.",
                        "Wave brightly colored fabric if you hear or see aircraft."
                    ])
                ]
            ),
            Topic(
                title: "Sound Signals",
                summary: "Audio methods to alert rescuers to your location.",
                tags: ["whistle", "sounds", "yelling", "noise", "audio"],
                sections: [
                    Section(heading: "Whistle Signals", body: [
                        "Three short blasts is the universal distress signal.",
                        "A whistle carries much further than the human voice.",
                        "Whistles don't tire you out like yelling does.",
                        "Blow at regular intervals when you hear or see potential rescuers."
                    ]),
                    Section(heading: "Improvised Noise Makers", body: [
                        "Bang rocks together - the sound carries well.",
                        "Hit hollow logs with sticks for a drum-like sound.",
                        "Metal objects clanged together can be heard far away.",
                        "Keep noise-making items near you at all times."
                    ]),
                    Section(heading: "When to Signal", body: [
                        "At dawn and dusk when air is most still and sound travels furthest.",
                        "When you hear aircraft, vehicles, or voices.",
                        "At regular intervals throughout the day - rescuers may be nearby.",
                        "Don't exhaust yourself - use efficient methods like whistles."
                    ])
                ]
            ),
            Topic(
                title: "Preparing for Rescue",
                summary: "Be ready when help arrives so you can be found quickly.",
                tags: ["rescue", "helicopter", "clearing", "visibility", "found"],
                sections: [
                    Section(heading: "Create a Visible Camp", body: [
                        "Choose or create a location visible from the air.",
                        "Clear a small area if you're in dense forest.",
                        "Keep signals prepared and ready to use quickly.",
                        "Maintain your ground-to-air signals daily."
                    ]),
                    Section(heading: "Helicopter Landing Zones", body: [
                        "If rescue is imminent, clear an area about 60 feet in diameter.",
                        "Remove loose debris that could blow around.",
                        "Mark the center clearly but remove it before landing.",
                        "Stay low and approach only when signaled - helicopter blades are deadly."
                    ], warning: "Never approach a helicopter without a clear signal from the crew. Stay low and approach from the front where the pilot can see you."),
                    Section(heading: "Nighttime Visibility", body: [
                        "Maintain a fire that can be built up quickly if you hear aircraft.",
                        "Keep a flashlight ready if you have one.",
                        "Phone screens can be used as flashlights even with low battery.",
                        "Wave any light source back and forth to signal."
                    ])
                ]
            )
        ]
    )

    // MARK: - First Aid Basics
    static let firstAidBasics = Category(
        title: "First Aid Basics",
        systemImage: "cross.case",
        description: "Treating injuries and medical issues in the wilderness with limited resources.",
        topics: [
            Topic(
                title: "Wound Care",
                summary: "Cleaning and protecting cuts and scrapes to prevent infection.",
                tags: ["wounds", "cuts", "bleeding", "infection", "bandaging"],
                sections: [
                    Section(heading: "Stop the Bleeding", body: [
                        "Apply direct pressure with the cleanest material available.",
                        "Maintain pressure for at least 15 minutes without peeking.",
                        "If blood soaks through, add more material on top - don't remove the first layer.",
                        "Elevate the wound above the heart if possible."
                    ], warning: "Severe bleeding that spurts or won't stop with pressure is life-threatening. Maintain pressure and get emergency help immediately."),
                    Section(heading: "Cleaning Wounds", body: [
                        "Once bleeding stops, clean the wound with the cleanest water available.",
                        "Irrigate by pouring water over and through the wound.",
                        "Remove any visible debris gently.",
                        "If you only have untreated water, it's better than not cleaning at all."
                    ]),
                    Section(heading: "Protecting the Wound", body: [
                        "Cover with the cleanest material available.",
                        "Change dressings at least daily or when wet/soiled.",
                        "Watch for signs of infection: increasing redness, swelling, warmth, pus.",
                        "Keep the area as dry and clean as possible."
                    ]),
                    Section(heading: "Signs of Infection", body: [
                        "Red streaks extending from the wound",
                        "Increasing pain after the first day",
                        "Pus or foul-smelling discharge",
                        "Fever or general feelings of illness"
                    ], warning: "Wound infections can become life-threatening. If you see signs of infection, getting medical help becomes urgent.")
                ]
            ),
            Topic(
                title: "Sprains and Strains",
                summary: "Managing joint and muscle injuries when you're far from help.",
                tags: ["sprains", "ankle", "swelling", "RICE", "injuries"],
                sections: [
                    Section(heading: "The RICE Method", body: [
                        "Rest: Stop using the injured area immediately.",
                        "Ice: Apply cold water or cold stream-soaked cloth if available.",
                        "Compression: Wrap firmly but not tight enough to cut off circulation.",
                        "Elevation: Keep the injury above heart level when resting."
                    ]),
                    Section(heading: "Improvised Splinting", body: [
                        "Use straight sticks padded with clothing or leaves.",
                        "Immobilize the joint above and below the injury.",
                        "Tie firmly but check circulation regularly.",
                        "The goal is to prevent movement, not cut off blood flow."
                    ]),
                    Section(heading: "Can You Walk On It?", body: [
                        "A mild sprain might allow careful walking.",
                        "If weight-bearing causes severe pain, you need to stay put.",
                        "Walking on a bad sprain can turn it into a serious injury.",
                        "Use a sturdy stick as a crutch if you must move."
                    ])
                ]
            ),
            Topic(
                title: "Heat and Cold Injuries",
                summary: "Recognizing and treating temperature-related emergencies.",
                tags: ["hypothermia", "heat stroke", "frostbite", "cold", "heat"],
                sections: [
                    Section(heading: "Hypothermia", body: [
                        "Symptoms: Shivering, confusion, slurred speech, drowsiness",
                        "Get the person dry and into shelter immediately.",
                        "Remove wet clothing and replace with dry layers.",
                        "Warm the core first - share body heat skin-to-skin if necessary.",
                        "Give warm (not hot) drinks if the person is alert enough to swallow."
                    ], warning: "Severe hypothermia (when shivering stops, confusion is extreme) is a medical emergency. Handle the person very gently - sudden movement can cause heart problems."),
                    Section(heading: "Heat Exhaustion", body: [
                        "Symptoms: Heavy sweating, weakness, cool pale skin, nausea",
                        "Move to shade immediately.",
                        "Remove excess clothing.",
                        "Apply cool water to skin, especially neck, armpits, groin.",
                        "Give small sips of water if alert."
                    ]),
                    Section(heading: "Heat Stroke", body: [
                        "Symptoms: High body temp, hot dry skin, confusion, unconsciousness",
                        "This is a life-threatening emergency.",
                        "Cool the person by any means available - wet clothing, immersion in water.",
                        "Focus on head, neck, armpits, and groin.",
                        "Get emergency help immediately."
                    ], warning: "Heat stroke can be fatal within minutes. Aggressive cooling is more important than anything else."),
                    Section(heading: "Frostbite", body: [
                        "Symptoms: Pale/waxy skin, numbness, hard texture",
                        "Do NOT rub frostbitten areas - this causes tissue damage.",
                        "Do NOT thaw if there's any chance of refreezing - that's worse.",
                        "Warm gradually with body heat or warm (not hot) water.",
                        "Expect severe pain as tissue thaws - this is normal."
                    ])
                ]
            ),
            Topic(
                title: "Blisters and Foot Care",
                summary: "Preventing and treating foot problems that can immobilize you.",
                tags: ["blisters", "feet", "walking", "prevention", "care"],
                sections: [
                    Section(heading: "Prevention Is Key", body: [
                        "Stop immediately when you feel a hot spot forming.",
                        "Apply tape, moleskin, or even a leaf over the area.",
                        "Keep feet as dry as possible - change socks if you can.",
                        "Adjust laces to reduce friction points."
                    ]),
                    Section(heading: "Treating Blisters", body: [
                        "Small blisters: Leave intact and protect with padding.",
                        "Large blisters: May need draining - sterilize needle with fire first.",
                        "Drain from the edge, leave the skin intact as natural bandage.",
                        "Cover and protect from further friction."
                    ]),
                    Section(heading: "Daily Foot Care", body: [
                        "Inspect feet every evening for problems.",
                        "Air feet out when resting.",
                        "Massage feet to maintain circulation.",
                        "Keep toenails trimmed to prevent problems."
                    ])
                ]
            )
        ]
    )

    // MARK: - Weather Safety
    static let weatherSafety = Category(
        title: "Weather Safety",
        systemImage: "cloud.bolt",
        description: "Reading weather signs and protecting yourself from dangerous conditions.",
        topics: [
            Topic(
                title: "Reading Weather Signs",
                summary: "Natural indicators that weather is changing.",
                tags: ["weather", "clouds", "storms", "prediction", "signs"],
                sections: [
                    Section(heading: "Cloud Patterns", body: [
                        "High wispy clouds (cirrus) often indicate change coming in 24-48 hours.",
                        "Tall building clouds (cumulonimbus) mean thunderstorms are developing.",
                        "A halo around sun or moon suggests rain within 12-24 hours.",
                        "Low dark clouds moving fast indicate immediate bad weather."
                    ]),
                    Section(heading: "Wind Changes", body: [
                        "Sudden wind direction change often precedes a weather front.",
                        "Increasing wind usually means worsening weather approaching.",
                        "Very still air before a storm can indicate severe weather coming.",
                        "Wind from the east often brings moisture in many regions."
                    ]),
                    Section(heading: "Other Natural Signs", body: [
                        "Campfire smoke that descends or swirls indicates low pressure (bad weather).",
                        "Strong scents in the air can mean rain is coming.",
                        "Birds often fly low before storms.",
                        "Unusual quiet in the forest can precede severe weather."
                    ])
                ]
            ),
            Topic(
                title: "Thunderstorm Safety",
                summary: "What to do when lightning threatens.",
                tags: ["lightning", "thunder", "storms", "safety", "shelter"],
                sections: [
                    Section(heading: "The 30/30 Rule", body: [
                        "If time between lightning and thunder is 30 seconds or less, seek shelter.",
                        "Stay sheltered until 30 minutes after the last thunder.",
                        "Sound travels about 1 mile every 5 seconds.",
                        "If you can't count to 30 before thunder, lightning is dangerously close."
                    ], warning: "Lightning kills. It can strike miles ahead of a storm. If you hear thunder, you're within striking distance."),
                    Section(heading: "Best Shelter Options", body: [
                        "A substantial building or vehicle with metal roof is safest.",
                        "A low area away from tall objects is better than nothing.",
                        "Dense forest with uniform tree heights offers some protection.",
                        "A cave (if not wet and not touching walls) can work."
                    ]),
                    Section(heading: "What to Avoid", body: [
                        "Isolated tall trees - they attract lightning.",
                        "Hilltops and ridge lines - you become the tallest object.",
                        "Open water and beaches - extremely dangerous.",
                        "Metal fences, poles, and equipment."
                    ]),
                    Section(heading: "If Caught in the Open", body: [
                        "Do NOT lie flat - this increases your ground contact.",
                        "Crouch low with feet together, hands on knees.",
                        "Minimize contact with the ground.",
                        "If in a group, spread out - don't cluster together."
                    ])
                ]
            ),
            Topic(
                title: "Extreme Heat Survival",
                summary: "Staying safe and functional in hot conditions.",
                tags: ["heat", "sun", "shade", "hydration", "desert"],
                sections: [
                    Section(heading: "Fundamentals", body: [
                        "Rest during the hottest hours (10am - 4pm).",
                        "Travel during dawn, dusk, and night if you must move.",
                        "Stay in shade whenever possible.",
                        "Wear loose, light-colored clothing that covers skin."
                    ]),
                    Section(heading: "Water Management", body: [
                        "Never ration water in extreme heat - drink when thirsty.",
                        "Eat less - digestion requires water.",
                        "Don't wait until you're desperate to find water.",
                        "You may need a gallon or more per day in hot conditions."
                    ], warning: "Dehydration in extreme heat can incapacitate you within hours. Water is your absolute priority."),
                    Section(heading: "Improvised Cooling", body: [
                        "Wet your clothing if you have water to spare - evaporation cools you.",
                        "Focus cooling on wrists, neck, and head.",
                        "Dig down a few inches - soil below surface is cooler.",
                        "A wet cloth on your head under a hat helps significantly."
                    ])
                ]
            )
        ]
    )

    // MARK: - Wildlife & Insects
    static let wildlifeAndInsects = Category(
        title: "Wildlife & Insects",
        systemImage: "ant",
        description: "Coexisting safely with animals you may encounter in the wilderness.",
        topics: [
            Topic(
                title: "Avoiding Animal Encounters",
                summary: "Prevention is your best strategy with wildlife.",
                tags: ["wildlife", "bears", "prevention", "camp", "animals"],
                sections: [
                    Section(heading: "General Prevention", body: [
                        "Make noise while traveling - most animals avoid humans if warned.",
                        "Never approach or feed wildlife.",
                        "Travel in daylight when possible.",
                        "Be especially alert at dawn and dusk when many animals are active."
                    ]),
                    Section(heading: "Food Storage", body: [
                        "Store food away from your sleeping area.",
                        "Hang food at least 10 feet high and 4 feet from tree trunk if possible.",
                        "Cook and eat at least 100 yards from where you sleep.",
                        "Don't sleep in clothes you cooked in."
                    ]),
                    Section(heading: "Reading Animal Signs", body: [
                        "Fresh tracks, scat, and claw marks indicate recent animal activity.",
                        "Disturbed earth and overturned logs suggest foraging.",
                        "Strong musky or urine smells may indicate territory marking.",
                        "If you see fresh signs, be especially alert."
                    ]),
                    Section(heading: "If You See Wildlife", body: [
                        "Stop and stay calm - don't run.",
                        "Make yourself appear larger.",
                        "Speak calmly and back away slowly.",
                        "Give the animal plenty of space and an escape route."
                    ])
                ]
            ),
            Topic(
                title: "Insect Protection",
                summary: "Defending against biting and stinging insects.",
                tags: ["insects", "mosquitoes", "bites", "ticks", "protection"],
                sections: [
                    Section(heading: "Physical Protection", body: [
                        "Wear long sleeves and pants tucked into socks.",
                        "Light-colored clothing makes ticks easier to spot.",
                        "Use a head net if mosquitoes are severe.",
                        "Sleep under cover - even a light sheet helps."
                    ]),
                    Section(heading: "Natural Repellents", body: [
                        "Smoke from your fire deters many insects.",
                        "Certain plants may help - try rubbing crushed pine needles on skin.",
                        "Mud applied to skin creates a physical barrier.",
                        "These are less effective than commercial repellents but better than nothing."
                    ]),
                    Section(heading: "Tick Checks", body: [
                        "Check your entire body twice daily in tick country.",
                        "Focus on warm areas: armpits, groin, hairline, behind ears.",
                        "Remove ticks by pulling straight out with steady pressure.",
                        "Don't twist, burn, or apply substances to attached ticks."
                    ], warning: "Ticks can transmit serious diseases. Remove them promptly and watch for rashes or flu-like symptoms in the following weeks."),
                    Section(heading: "Stinging Insects", body: [
                        "Avoid wearing scented products.",
                        "Don't swat at wasps or bees - move away calmly.",
                        "Check shoes and clothing before putting them on.",
                        "Be careful around food - stinging insects are attracted to sweet foods."
                    ])
                ]
            ),
            Topic(
                title: "Snakes and Reptiles",
                summary: "Staying safe in areas with venomous snakes.",
                tags: ["snakes", "bites", "venom", "reptiles", "safety"],
                sections: [
                    Section(heading: "Prevention", body: [
                        "Watch where you step and put your hands.",
                        "Step on logs rather than over them - snakes hide alongside.",
                        "Use a stick to probe ahead in thick vegetation.",
                        "Avoid rock piles and dense brush where snakes shelter."
                    ]),
                    Section(heading: "If Bitten", body: [
                        "Stay calm - panic increases heart rate and venom spread.",
                        "Move away from the snake to avoid additional bites.",
                        "Remove rings and tight clothing near the bite.",
                        "Keep the bitten area below heart level if possible.",
                        "Get medical help as soon as possible."
                    ], warning: "Do NOT cut the bite, suck out venom, or apply a tourniquet. These outdated methods cause additional harm."),
                    Section(heading: "What NOT to Do", body: [
                        "Don't cut the wound or try to suck out venom.",
                        "Don't apply ice or a tourniquet.",
                        "Don't drink alcohol or take aspirin.",
                        "Don't try to capture or kill the snake."
                    ])
                ]
            )
        ]
    )

    // MARK: - Navigation Without Maps
    static let navigationWithoutMaps = Category(
        title: "Navigation Without Maps",
        systemImage: "safari",
        description: "Basic orientation techniques when you have no electronic devices or maps.",
        topics: [
            Topic(
                title: "Using the Sun",
                summary: "Basic direction-finding using the sun's position.",
                tags: ["sun", "direction", "shadow", "east", "west"],
                sections: [
                    Section(heading: "Basic Sun Facts", body: [
                        "The sun rises in the east and sets in the west.",
                        "At midday in the Northern Hemisphere, the sun is due south.",
                        "In the Southern Hemisphere, the midday sun is due north.",
                        "These are approximations that vary by latitude and season."
                    ]),
                    Section(heading: "Shadow Stick Method", body: [
                        "Place a straight stick upright in the ground.",
                        "Mark the tip of its shadow with a stone.",
                        "Wait 15-30 minutes and mark the new shadow tip.",
                        "A line from the first mark to the second points roughly east.",
                        "A line perpendicular to this points roughly north-south."
                    ]),
                    Section(heading: "Watch Method", body: [
                        "Point the hour hand at the sun.",
                        "The midpoint between the hour hand and 12 o'clock indicates south (Northern Hemisphere).",
                        "In the Southern Hemisphere, point 12 at the sun and the midpoint indicates north.",
                        "This is a rough approximation only."
                    ]),
                    Section(heading: "Limitations", body: [
                        "Overcast conditions make sun navigation difficult.",
                        "Near the equator, the sun may be directly overhead.",
                        "These methods give general direction, not precise bearings.",
                        "Use multiple methods together for better accuracy."
                    ])
                ]
            ),
            Topic(
                title: "Using Stars",
                summary: "Finding direction at night using the stars.",
                tags: ["stars", "night", "north star", "navigation", "sky"],
                sections: [
                    Section(heading: "Finding Polaris (Northern Hemisphere)", body: [
                        "Locate the Big Dipper constellation.",
                        "Find the two stars at the end of the 'cup' (opposite the handle).",
                        "Draw an imaginary line through these two stars.",
                        "Extend this line about 5 times the distance between the stars.",
                        "This leads to Polaris, the North Star."
                    ]),
                    Section(heading: "Polaris Indicates True North", body: [
                        "Polaris barely moves throughout the night.",
                        "It's not the brightest star, but it's consistent.",
                        "A line from you to Polaris points north.",
                        "The horizon directly below Polaris is north."
                    ]),
                    Section(heading: "Southern Cross (Southern Hemisphere)", body: [
                        "Find the Southern Cross constellation (four bright stars in a cross).",
                        "Imagine a line extending from the long axis of the cross.",
                        "Extend this line about 4.5 times the cross's length.",
                        "Where this imaginary point meets the horizon is roughly south."
                    ])
                ]
            ),
            Topic(
                title: "Natural Navigation Cues",
                summary: "Environmental signs that can indicate direction.",
                tags: ["moss", "trees", "natural", "cues", "direction"],
                sections: [
                    Section(heading: "Reliability Warning", body: [
                        "Natural indicators are often unreliable and vary by location.",
                        "Never rely on a single natural indicator.",
                        "Use these only as rough guides in combination with other methods.",
                        "Local conditions can override general rules."
                    ], warning: "Myths like 'moss grows on the north side of trees' are unreliable. Moss grows wherever conditions are moist and shaded."),
                    Section(heading: "More Reliable Indicators", body: [
                        "Trees on the edge of clearings often lean toward the light (south in Northern Hemisphere).",
                        "Snow melts faster on south-facing slopes (Northern Hemisphere).",
                        "Spider webs tend to be on the south side of trees (in north temperate areas).",
                        "These are tendencies, not rules."
                    ]),
                    Section(heading: "Terrain Features", body: [
                        "Rivers generally flow downhill and often lead to larger bodies of water.",
                        "Following water downstream may eventually lead to civilization.",
                        "However, wilderness rivers can also lead to more wilderness.",
                        "Consider what you know about the larger geography."
                    ])
                ]
            )
        ]
    )

    // MARK: - Fire Safety
    static let fireSafety = Category(
        title: "Fire Safety",
        systemImage: "flame",
        description: "Fire provides warmth, light, rescue signaling, and water purification - but must be managed carefully.",
        topics: [
            Topic(
                title: "Gathering Fire Materials",
                summary: "The three stages of fuel you need for a successful fire.",
                tags: ["tinder", "kindling", "fuel", "materials", "preparation"],
                sections: [
                    Section(heading: "Tinder", body: [
                        "Tinder catches fire easily and burns quickly.",
                        "Examples: dry grass, dry leaves, birch bark, cotton fluff, fine wood shavings.",
                        "Tinder must be completely dry.",
                        "Gather at least two generous handfuls before starting."
                    ]),
                    Section(heading: "Kindling", body: [
                        "Kindling is small sticks that catch from tinder and sustain flame.",
                        "Dead twigs still attached to trees are often driest.",
                        "Twigs should be pencil-thickness or smaller.",
                        "Gather a large double handful."
                    ]),
                    Section(heading: "Fuel", body: [
                        "Fuel is larger wood that keeps the fire burning.",
                        "Start with finger-thick, progress to wrist-thick.",
                        "Dead standing wood is usually driest.",
                        "Gather much more than you think you need."
                    ]),
                    Section(heading: "Wet Conditions", body: [
                        "Look for dry materials under evergreen trees and overhangs.",
                        "Dead standing wood is drier than wood on the ground.",
                        "Shave wet bark off sticks to reach dry wood inside.",
                        "Use your knife to create feather sticks (thin curls still attached to stick)."
                    ])
                ]
            ),
            Topic(
                title: "Building Your Fire",
                summary: "How to arrange materials for a successful fire.",
                tags: ["fire building", "technique", "structure", "lighting", "flames"],
                sections: [
                    Section(heading: "Site Selection", body: [
                        "Choose a location protected from wind.",
                        "Clear a circle at least 10 feet diameter of flammable debris.",
                        "Never build under low-hanging branches.",
                        "Avoid building on deep organic material (can smolder underground)."
                    ], warning: "Forest fires can start from a single spark. Clear your fire area thoroughly and always have water or dirt nearby."),
                    Section(heading: "The Teepee Method", body: [
                        "Place a tinder bundle in the center of your cleared area.",
                        "Lean small kindling around the tinder in a teepee shape.",
                        "Leave an opening on the windward side for lighting.",
                        "Light the tinder and gently blow at the base to encourage flame.",
                        "Add larger kindling as fire grows, maintaining teepee shape."
                    ]),
                    Section(heading: "The Log Cabin Method", body: [
                        "Place two pieces of fuel parallel, about 1 foot apart.",
                        "Lay two more pieces perpendicular on top, like building a cabin.",
                        "Continue building up, each layer perpendicular to the last.",
                        "Place tinder and kindling in the center.",
                        "This creates excellent airflow."
                    ]),
                    Section(heading: "Troubleshooting", body: [
                        "Fire won't start: materials are probably damp - find drier materials.",
                        "Fire smokes but won't flame: not enough air - blow gently at the base.",
                        "Fire keeps going out: kindling too large - use smaller pieces.",
                        "Fire burns then dies: add fuel gradually, don't smother it."
                    ])
                ]
            ),
            Topic(
                title: "Fire Without Matches",
                summary: "Alternative methods to start fire when you have no lighter or matches.",
                tags: ["flint", "friction", "spark", "primitive", "fire starting"],
                sections: [
                    Section(heading: "Important Reality Check", body: [
                        "Primitive fire-starting is extremely difficult.",
                        "It requires perfect materials, technique, and significant energy.",
                        "Focus on preserving existing fire rather than making new fire.",
                        "If you have any modern fire-starting tools, use them."
                    ], warning: "Don't exhaust yourself attempting friction fire unless absolutely necessary. It's far harder than it looks."),
                    Section(heading: "Spark Methods (Easier)", body: [
                        "Strike steel against flint or hard rock at sharp angle.",
                        "Direct sparks onto very fine, dry tinder.",
                        "Battery and steel wool: touch both terminals with fine steel wool (short circuit creates heat).",
                        "These methods require proper materials but less technique."
                    ]),
                    Section(heading: "Friction Methods (Very Difficult)", body: [
                        "Hand drill: spin a hardwood stick against a softwood base.",
                        "Bow drill: use a bow to spin the drill faster.",
                        "Both require: exact wood types, very dry materials, significant skill.",
                        "Practice at home first - this is not beginner-friendly."
                    ]),
                    Section(heading: "Maintaining Fire", body: [
                        "Once you have fire, keeping it is easier than restarting.",
                        "Bank fire at night: cover with ash, add large slow-burning logs.",
                        "In morning, uncover coals and add tinder.",
                        "Keep emergency tinder dry at all times."
                    ])
                ]
            ),
            Topic(
                title: "Fire Safety Rules",
                summary: "Critical safety practices for wilderness fire use.",
                tags: ["safety", "extinguish", "control", "danger", "rules"],
                sections: [
                    Section(heading: "Fire Control", body: [
                        "Never leave fire unattended.",
                        "Keep fire small - you don't need a bonfire.",
                        "Have water or dirt ready to control fire.",
                        "Watch for floating embers, especially in wind."
                    ], warning: "Wildfires kill and cause massive destruction. A survival fire is no use if it burns down the forest with you in it."),
                    Section(heading: "Complete Extinguishing", body: [
                        "Drown fire with water, stir ashes, drown again.",
                        "Continue until no hissing sounds.",
                        "Feel ashes carefully - they should be cool to touch.",
                        "Scatter ashes if you're moving on."
                    ]),
                    Section(heading: "Shelter Fire Safety", body: [
                        "Keep fire at least 15 feet from shelter.",
                        "Position yourself between fire and wind.",
                        "Build reflector wall behind fire to direct heat toward you.",
                        "Never sleep with fire burning inside or very close to shelter."
                    ])
                ]
            )
        ]
    )

    // MARK: - Food Priorities
    static let foodPriorities = Category(
        title: "Food Priorities",
        systemImage: "leaf",
        description: "For a 2-3 day survival situation, food is the lowest priority - but understanding it helps.",
        topics: [
            Topic(
                title: "Understanding Food Priority",
                summary: "Why food is less urgent than you think in short-term survival.",
                tags: ["priority", "starvation", "calories", "hunger", "survival"],
                sections: [
                    Section(heading: "The Timeline of Survival", body: [
                        "You can survive 3 minutes without air.",
                        "You can survive 3 hours in harsh conditions without shelter.",
                        "You can survive 3 days without water.",
                        "You can survive 3 weeks without food.",
                        "For 2-3 days, food is your lowest priority."
                    ]),
                    Section(heading: "Why Not to Prioritize Food", body: [
                        "Searching for food expends energy you may not replace.",
                        "Foraging in unfamiliar areas can be dangerous.",
                        "Eating unknown foods can cause illness that's worse than hunger.",
                        "Your body has enough reserves for several days."
                    ]),
                    Section(heading: "Energy Conservation", body: [
                        "In a short-term survival situation, conserve energy instead of foraging.",
                        "Rest as much as possible.",
                        "Focus on shelter, water, and signaling.",
                        "Let hunger motivate you to improve your rescue efforts."
                    ])
                ]
            ),
            Topic(
                title: "What NOT to Eat",
                summary: "Dangerous foods to avoid when you're not an expert forager.",
                tags: ["poison", "dangerous", "avoid", "toxic", "mushrooms"],
                sections: [
                    Section(heading: "Mushrooms - Avoid All", body: [
                        "Many deadly mushrooms look nearly identical to safe ones.",
                        "Even experts make fatal mistakes.",
                        "Toxins may not cause symptoms until organ damage is done.",
                        "No survival situation is improved by mushroom poisoning."
                    ], warning: "Do NOT eat any mushrooms in a survival situation unless you are an absolute expert. Death can occur days later when rescue was otherwise coming."),
                    Section(heading: "Plants to Avoid", body: [
                        "Any plant with milky or discolored sap.",
                        "Plants with three-leaf growth patterns (often poison ivy/oak/sumac).",
                        "Umbrella-shaped flower clusters (many are toxic).",
                        "Plants with shiny leaves.",
                        "Any plant that smells like almonds (may contain cyanide)."
                    ]),
                    Section(heading: "Universal Edibility Test Warning", body: [
                        "You may have read about 'testing' plants by rubbing on skin then lips.",
                        "This test is unreliable and takes 24+ hours to complete properly.",
                        "Many toxins don't cause skin reactions but are still deadly.",
                        "In a 2-3 day situation, this test is not worthwhile."
                    ], warning: "The Universal Edibility Test is not reliable and takes too long for short-term survival. Don't risk poisoning yourself."),
                    Section(heading: "Berries - Extreme Caution", body: [
                        "Many berries are toxic, and colors don't indicate safety.",
                        "Only eat berries you can 100% positively identify.",
                        "White and yellow berries are toxic more often.",
                        "Blue and black berries are safe more often, but not always."
                    ])
                ]
            ),
            Topic(
                title: "Safest Food Options",
                summary: "If you must eat, these categories carry the lowest risk.",
                tags: ["safe food", "insects", "grubs", "fishing", "simple"],
                sections: [
                    Section(heading: "Insects and Grubs", body: [
                        "Insects are high in protein and mostly safe.",
                        "Avoid brightly colored insects (often toxic).",
                        "Remove legs and wings before eating.",
                        "Grubs found in rotting logs are calorie-dense.",
                        "Cook insects when possible."
                    ], warning: "Even insects should be cooked if possible to kill parasites. Don't eat insects that have been dead for a while."),
                    Section(heading: "Simple Fishing", body: [
                        "If you have fishing supplies or can improvise, fish is safe.",
                        "Use hooks from safety pins, thorns, or carved bone.",
                        "Line from shoelaces, unraveled fabric, or plant fibers.",
                        "Cook fish thoroughly.",
                        "Don't exhaust yourself fishing - it should be opportunistic."
                    ]),
                    Section(heading: "If You Know Local Plants", body: [
                        "Only eat plants you can identify with 100% certainty.",
                        "Many familiar plants have toxic lookalikes.",
                        "'Pretty sure' is not certain enough.",
                        "When in doubt, go without."
                    ]),
                    Section(heading: "Rationing What You Have", body: [
                        "If you brought food, use it strategically.",
                        "Small amounts spread out maintain morale and energy better.",
                        "High-calorie, low-water foods are best.",
                        "Don't eat if you have no water - digestion requires water."
                    ])
                ]
            )
        ]
    )

    // MARK: - Mental Resilience
    static let mentalResilience = Category(
        title: "Mental Resilience",
        systemImage: "brain.head.profile",
        description: "Your mental state is your most important survival tool. Managing fear and maintaining hope.",
        topics: [
            Topic(
                title: "Managing Fear and Panic",
                summary: "Techniques to stay calm when your mind wants to panic.",
                tags: ["fear", "panic", "calm", "breathing", "psychology"],
                sections: [
                    Section(heading: "Understanding Fear", body: [
                        "Fear is natural and has kept humans alive for millennia.",
                        "However, panic leads to bad decisions.",
                        "You can feel afraid and still act rationally.",
                        "Acknowledge the fear, then choose your actions deliberately."
                    ]),
                    Section(heading: "Breathing Techniques", body: [
                        "Box breathing: Inhale 4 counts, hold 4, exhale 4, hold 4. Repeat.",
                        "Slow, deep breathing activates your calming nervous system.",
                        "Focus entirely on the breath to interrupt panic spirals.",
                        "This works immediately and can be done anywhere."
                    ]),
                    Section(heading: "Ground Yourself", body: [
                        "5-4-3-2-1 technique: Name 5 things you see, 4 you hear, 3 you feel, 2 you smell, 1 you taste.",
                        "This brings you into the present moment.",
                        "Panic lives in 'what if' - the present is manageable.",
                        "Focus on what you can control right now."
                    ]),
                    Section(heading: "Self-Talk", body: [
                        "Speak encouragement out loud - it's not silly, it works.",
                        "'I can handle this.' 'One step at a time.' 'I will be found.'",
                        "Replace catastrophic thoughts with realistic ones.",
                        "Be your own coach and supporter."
                    ])
                ]
            ),
            Topic(
                title: "Maintaining Hope",
                summary: "Hope is a survival skill. People who believe they'll survive often do.",
                tags: ["hope", "morale", "positive", "mindset", "survival"],
                sections: [
                    Section(heading: "The Will to Survive", body: [
                        "Throughout history, people have survived 'impossible' situations.",
                        "The common factor is the determination to live.",
                        "People who give up mentally often stop taking survival actions.",
                        "Your mindset directly affects your survival."
                    ]),
                    Section(heading: "Set Small Goals", body: [
                        "Don't think about 'getting out' - think about the next task.",
                        "'I will gather tinder.' 'I will find water.' 'I will improve my shelter.'",
                        "Completing small goals builds momentum and confidence.",
                        "Celebrate small successes - they matter."
                    ]),
                    Section(heading: "Think of Who's Waiting", body: [
                        "Picture the people who love you and are waiting for you.",
                        "Think about future experiences you want to have.",
                        "You have reasons to survive - remind yourself of them.",
                        "Let love be a motivation to keep going."
                    ]),
                    Section(heading: "Stay Occupied", body: [
                        "Idle minds wander to dark places.",
                        "Keep busy improving your situation.",
                        "Even organizing your small camp gives purpose.",
                        "Sing, talk to yourself, recite things you know."
                    ])
                ]
            ),
            Topic(
                title: "Sleep in Survival Situations",
                summary: "Rest is essential even when anxiety makes it difficult.",
                tags: ["sleep", "rest", "insomnia", "recovery", "energy"],
                sections: [
                    Section(heading: "Why Sleep Matters", body: [
                        "Sleep deprivation impairs judgment as much as alcohol.",
                        "Your body repairs and conserves energy during sleep.",
                        "Decision-making deteriorates rapidly without rest.",
                        "Even poor sleep is better than no sleep."
                    ]),
                    Section(heading: "Sleeping When Anxious", body: [
                        "Accept that you may not sleep well - that's okay.",
                        "Lie still and rest even if true sleep won't come.",
                        "Use breathing exercises to calm your mind.",
                        "Don't fight insomnia - rest is still beneficial."
                    ]),
                    Section(heading: "Sleep Schedule", body: [
                        "Sleep when it's dark - conserve flashlight/fire resources.",
                        "Short naps during the day can help if night sleep is poor.",
                        "Don't sleep in the hottest part of the day without shade.",
                        "Set mental 'wake-up calls' if you're worried about oversleeping."
                    ]),
                    Section(heading: "Making Sleep Possible", body: [
                        "The more comfortable your shelter, the better you'll sleep.",
                        "Insulate yourself from cold ground - this is crucial.",
                        "Full bladder? Go before trying to sleep.",
                        "A small fire maintained through the night provides comfort."
                    ])
                ]
            )
        ]
    )

    // MARK: - Night Safety
    static let nightSafety = Category(
        title: "Night Safety",
        systemImage: "moon.stars",
        description: "Darkness brings challenges. Prepare before sunset and know how to stay safe.",
        topics: [
            Topic(
                title: "Preparing for Nightfall",
                summary: "What to accomplish before darkness falls.",
                tags: ["sunset", "preparation", "evening", "planning", "darkness"],
                sections: [
                    Section(heading: "The Golden Hour", body: [
                        "The hour before sunset is critical for preparation.",
                        "All major tasks (shelter, fire, water) should be done by now.",
                        "Gather enough firewood for the entire night.",
                        "Collect extra water if your source is far away."
                    ], warning: "Once darkness falls, everything becomes much harder. Stop exploring or gathering and focus on your camp."),
                    Section(heading: "Fire Preparation", body: [
                        "Prepare enough fuel to last through the night.",
                        "Stack fuel close enough to reach without leaving shelter.",
                        "Have tinder ready in case your fire dies.",
                        "Bank your fire (bury in ash) to make it last longer."
                    ]),
                    Section(heading: "Shelter Check", body: [
                        "Add extra insulation - nights are colder than you expect.",
                        "Make sure your shelter sheds water in case of rain.",
                        "Position yourself to maintain fire from inside shelter.",
                        "Use the bathroom before settling in."
                    ]),
                    Section(heading: "Organize Your Camp", body: [
                        "Know exactly where all your supplies are.",
                        "Keep important items (tools, light source, water) within reach.",
                        "Clear trip hazards around your fire.",
                        "You don't want to search for things in the dark."
                    ])
                ]
            ),
            Topic(
                title: "Staying Safe in Darkness",
                summary: "How to get through the night safely.",
                tags: ["night", "darkness", "safety", "animals", "fire"],
                sections: [
                    Section(heading: "Don't Travel at Night", body: [
                        "Risk of injury multiplies dramatically in darkness.",
                        "You can't see cliffs, holes, or obstacles.",
                        "Getting more lost becomes very easy.",
                        "Stay put until first light."
                    ]),
                    Section(heading: "Fire for Comfort and Safety", body: [
                        "Fire provides light, warmth, and psychological comfort.",
                        "Many animals avoid fire.",
                        "Fire gives you something to focus on through the night.",
                        "Don't let it go out if you can help it."
                    ]),
                    Section(heading: "Listening", body: [
                        "Your ears become your primary sense at night.",
                        "Most sounds are normal forest noises - try not to be alarmed.",
                        "Listen for sounds that could be rescuers.",
                        "A whistle is more effective than shouting in darkness."
                    ]),
                    Section(heading: "Managing Fear of Dark", body: [
                        "Fear of darkness is natural and ancient.",
                        "Having a task (tending fire) helps manage fear.",
                        "Remind yourself that darkness itself cannot hurt you.",
                        "Dawn always comes."
                    ])
                ]
            ),
            Topic(
                title: "Using Light Sources",
                summary: "Managing your flashlight, phone, and fire for maximum benefit.",
                tags: ["flashlight", "phone", "battery", "light", "conservation"],
                sections: [
                    Section(heading: "Conserving Phone Battery", body: [
                        "Your phone is primarily for emergency calls - preserve it.",
                        "Airplane mode saves significant battery.",
                        "Dim screen brightness to minimum.",
                        "Use phone light only when absolutely necessary."
                    ]),
                    Section(heading: "Flashlight Strategy", body: [
                        "Use red light mode if available - preserves night vision.",
                        "Brief flashes are better than leaving light on.",
                        "Your eyes adapt to darkness - let them.",
                        "Save most battery for emergency signaling."
                    ]),
                    Section(heading: "Fire as Primary Light", body: [
                        "Use fire for general lighting to preserve batteries.",
                        "A good fire provides enough light for basic tasks.",
                        "Arrange reflective surfaces to increase light spread.",
                        "Spend electronic light sources only when necessary."
                    ])
                ]
            )
        ]
    )
}
