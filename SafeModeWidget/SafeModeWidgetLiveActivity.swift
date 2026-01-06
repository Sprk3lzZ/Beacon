//
//  SafeModeWidgetLiveActivity.swift
//  SafeModeWidget
//
//  Created by Yanis Zeghiche on 10/12/2025.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct SafeModeWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct SafeModeWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: SafeModeWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension SafeModeWidgetAttributes {
    fileprivate static var preview: SafeModeWidgetAttributes {
        SafeModeWidgetAttributes(name: "World")
    }
}

extension SafeModeWidgetAttributes.ContentState {
    fileprivate static var smiley: SafeModeWidgetAttributes.ContentState {
        SafeModeWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: SafeModeWidgetAttributes.ContentState {
         SafeModeWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: SafeModeWidgetAttributes.preview) {
   SafeModeWidgetLiveActivity()
} contentStates: {
    SafeModeWidgetAttributes.ContentState.smiley
    SafeModeWidgetAttributes.ContentState.starEyes
}
