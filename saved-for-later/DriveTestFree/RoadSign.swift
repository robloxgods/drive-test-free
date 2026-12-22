import SwiftUI

/// The road signs the app can draw. Raw values are used in questions.json.
enum RoadSign: String, Codable, CaseIterable, Identifiable {
    case stop, yield, schoolZone, railway
    case doNotEnter, noParking, noLeftTurn, noRightTurn, noStraight, noUTurn
    case noBicycles, noPedestrians, noPassing, keepRight, oneWay, bikeRoute, maximumSpeed, twoWayLeft
    case lightsAhead, stopAhead, slippery, hill, bump, rightLaneEnds, winding, sharpTurn
    case merge, roundabout, pedestrians, railwayAhead
    case roadWork, detour, slowMoving
    case noTrucks, noRightOnRed, keepLeft, rightTurnOnly, parkingAllowed, hospital, wrongWay, bicycleCrossing, crossroad, tIntersection, sideRoad, narrowBridge, pavementNarrows, lowClearance, chevron, slightCurve, doubleCurve, twoWayTraffic, dividedBegins, dividedEnds, truckEntrance, fallingRock, flagger, laneClosed, reservedLane, accessibleParking, laneUse, handLeft, handRight, handStop
    case curveAdvisory, snowyStop, communitySafetyZone, schoolBusAhead, deerCrossing, arrowBoard, shareTheRoad, hazardMarker, schoolZoneSpeed
    case uncontrolledIntersection, transitSignal, pedestrianHand, yellowArrow, bikeBox, sharrow, laneEnding
    case schoolBusBehind, schoolBusFront, schoolBusMedian, pedestrianCrossover, streetcarStop, busBay, yellowLight, flashingRed, darkSignal
    case solidLineLeft, brokenLineLeft, roundaboutEntry, railwayGate, emergencyBehind, stoppedEmergency, workZoneLane
    case chevronGroup, noStopping, snowmobileRoute, liftBridge, exitNumber, fireTruckEntrance, schoolBusLoading, waterOverRoad, longVehicle, slowerTraffic
    case flashingYellow, flashingGreen, crossingLights, allWayStop, blockedIntersection, passingCyclist, fireHydrant, parkedDownhill, snowPlow, wheelsOffEdge
    case truckWideTurn, behindTruck, passStreetcar, motorcycleLane, horseBuggy, greenLightCar, crossingGuard, crossingAtGreen, hovLane, nightGlare, moose, twoWayLeftTurn

    var id: String { rawValue }

    /// Describes what the sign looks like for VoiceOver, without giving away its meaning.
    var appearance: String {
        switch self {
        case .stop: "Red eight-sided sign with white letters"
        case .yield: "White triangle pointing down with a red border"
        case .schoolZone: "Yellow-green five-sided sign with two people walking"
        case .railway: "White X with a red outline"
        case .doNotEnter: "Red circle with a white horizontal bar"
        case .noParking: "Letter P in a red circle with a line through it"
        case .noLeftTurn: "Left-turn arrow in a red circle with a line through it"
        case .noRightTurn: "Right-turn arrow in a red circle with a line through it"
        case .noStraight: "Upward arrow in a red circle with a line through it"
        case .noUTurn: "U-shaped arrow in a red circle with a line through it"
        case .noBicycles: "Bicycle in a red circle with a line through it"
        case .noPedestrians: "Person walking in a red circle with a line through it"
        case .noPassing: "Two cars side by side in a red circle with a line through them"
        case .keepRight: "White sign with an arrow curving to the right of an island"
        case .oneWay: "Black sign with a white arrow pointing right"
        case .bikeRoute: "Bicycle inside a green circle"
        case .maximumSpeed: "White sign reading Maximum 50"
        case .twoWayLeft: "White sign with two arrows curving left from opposite directions"
        case .lightsAhead: "Yellow diamond with red, yellow and green circles"
        case .stopAhead: "Yellow diamond with a red octagon and an upward arrow"
        case .slippery: "Yellow diamond with a car and wavy tracks"
        case .hill: "Yellow diamond with a truck on a slope"
        case .bump: "Yellow diamond with two humps"
        case .rightLaneEnds: "Yellow diamond with the right line angling in toward the left"
        case .winding: "Yellow diamond with an S-shaped arrow"
        case .sharpTurn: "Yellow diamond with an arrow turning right at a corner"
        case .merge: "Yellow diamond with a side line joining an upward arrow"
        case .roundabout: "Yellow diamond with three arrows in a circle"
        case .pedestrians: "Yellow diamond with a person walking"
        case .railwayAhead: "Yellow diamond with a railway track crossing a road"
        case .roadWork: "Orange diamond with a person digging"
        case .detour: "Orange sign with a black arrow and the word detour"
        case .slowMoving: "Orange triangle with a red border"
        case .noTrucks: "Truck in a red circle with a line through it"
        case .noRightOnRed: "Right-turn arrow in a red circle with a line through it, above a traffic light showing red"
        case .keepLeft: "White sign with an arrow curving to the left of an island"
        case .rightTurnOnly: "Right-turn arrow inside a green circle"
        case .parkingAllowed: "Letter P inside a green circle"
        case .hospital: "Blue sign with a white letter H"
        case .wrongWay: "Red sign with the words wrong way"
        case .bicycleCrossing: "Yellow diamond with a bicycle"
        case .crossroad: "Yellow diamond with a black plus shape"
        case .tIntersection: "Yellow diamond with a black letter T shape"
        case .sideRoad: "Yellow diamond with a vertical line and a shorter line joining from the right"
        case .narrowBridge: "Yellow diamond with two lines that bend inward and run close together"
        case .pavementNarrows: "Yellow diamond with two lines that move closer together toward the top"
        case .lowClearance: "Yellow diamond reading 3.9 m between two arrowheads, above and below"
        case .chevron: "Yellow sign with a black arrowhead shape pointing right"
        case .slightCurve: "Yellow diamond with an arrow curving gently to the right"
        case .doubleCurve: "Yellow diamond with an arrow that bends right and then left"
        case .twoWayTraffic: "Yellow diamond with one arrow pointing down and one pointing up"
        case .dividedBegins: "Yellow diamond with an island at the top and arrows on each side of it"
        case .dividedEnds: "Yellow diamond with an island at the bottom and arrows on each side of it"
        case .truckEntrance: "Yellow diamond with a truck seen from the side"
        case .fallingRock: "Yellow diamond with rocks tumbling down a steep slope"
        case .flagger: "Orange diamond with a person holding a sign on a pole"
        case .laneClosed: "Orange diamond with the right line angling in toward the left"
        case .reservedLane: "Black sign with a white diamond outline above a downward arrow"
        case .accessibleParking: "White sign with a green letter P above a blue square showing a person in a wheelchair"
        case .laneUse: "White sign with a left-turn arrow beside a straight-ahead arrow"
        case .handLeft: "Car seen from behind with the driver's left arm straight out"
        case .handRight: "Car seen from behind with the driver's left arm bent upward"
        case .handStop: "Car seen from behind with the driver's left arm bent downward"
        case .curveAdvisory: "Yellow diamond with an arrow curving to the right, above a yellow tab reading 40 km/h"
        case .snowyStop: "Red eight-sided sign mostly covered in snow"
        case .communitySafetyZone: "White sign reading community safety zone"
        case .schoolBusAhead: "Yellow diamond with a school bus"
        case .deerCrossing: "Yellow diamond with a leaping deer"
        case .arrowBoard: "Black board with a large arrow of yellow lights pointing right"
        case .shareTheRoad: "Yellow diamond with a bicycle and a car, above a yellow tab reading share the road"
        case .hazardMarker: "Tall marker with yellow and black stripes sloping down to the right"
        case .schoolZoneSpeed: "White sign reading school zone, maximum 40, when flashing, with two yellow lights"
        case .uncontrolledIntersection: "Intersection seen from above with no signs or lights, and two cars arriving on different roads"
        case .transitSignal: "Traffic signal showing a white vertical bar"
        case .pedestrianHand: "Pedestrian signal showing an orange raised hand"
        case .yellowArrow: "Traffic signal showing a yellow left-turn arrow"
        case .bikeBox: "Lane seen from above with a green box showing a bicycle in front of a stop line, and a car behind the line"
        case .sharrow: "Lane seen from above with a white bicycle and two chevrons painted on it"
        case .laneEnding: "Two lanes seen from above, split by a wide line of short, closely spaced dashes, with a car in the right lane"
        case .schoolBusBehind: "Road seen from above with a stopped school bus showing red lights and its stop arm, and a car behind it"
        case .schoolBusFront: "Two-lane road seen from above with a stopped school bus showing red lights, and a car coming toward it in the other lane"
        case .schoolBusMedian: "Divided road seen from above with a grass median, a stopped school bus showing red lights, a car behind the bus, and a car on the other side of the median"
        case .pedestrianCrossover: "Road seen from above with a pedestrian crossover marked by white lines and X markings, a person crossing, and a car stopped before it"
        case .streetcarStop: "Road seen from above with a stopped streetcar, people walking from its doors to the curb, and a car in the lane beside it"
        case .busBay: "Road seen from above with a bus in a bus bay signalling left, and a car in the lane beside it"
        case .yellowLight: "Traffic signal showing a yellow light"
        case .flashingRed: "Traffic signal with the red light flashing"
        case .darkSignal: "Traffic signal with all of its lights off"
        case .solidLineLeft: "Two-lane road seen from above, with the centre line solid on the side of your car and broken on the other side"
        case .brokenLineLeft: "Two-lane road seen from above, with the centre line broken on the side of your car and solid on the other side"
        case .roundaboutEntry: "Roundabout seen from above with one car driving in the circle and another car waiting to enter"
        case .railwayGate: "Railway crossing seen from above with the gates down, a train on the tracks, and a car stopped back from the crossing"
        case .emergencyBehind: "Road seen from above with an ambulance with flashing lights coming up behind a car"
        case .stoppedEmergency: "Two-lane road seen from above with a police car stopped on the shoulder with flashing lights, and a car approaching in the right lane"
        case .workZoneLane: "Two-lane road seen from above with cones closing the right lane, a car stopped behind the cones, and a car coming the other way"
        case .chevronGroup: "Three yellow signs on posts, each with a black arrowhead shape pointing right"
        case .noStopping: "White sign with a stop sign shape in a red circle with a line through it, above arrows pointing left and right"
        case .snowmobileRoute: "Snowmobile inside a green circle"
        case .liftBridge: "Yellow diamond with one section of a bridge raised above water"
        case .exitNumber: "Green freeway sign with a road name, a town and a distance, and a small number tab at the top right"
        case .fireTruckEntrance: "Yellow diamond with a fire truck coming onto the road from the right"
        case .schoolBusLoading: "White sign reading school bus loading zone, with an arrow pointing right"
        case .waterOverRoad: "Yellow diamond with wavy lines of water crossing a road"
        case .longVehicle: "Yellow placard showing a truck pulling two trailers, above the word long between two arrows"
        case .slowerTraffic: "White sign reading slower traffic keep right"
        case .flashingYellow: "Traffic signal with the yellow light flashing"
        case .flashingGreen: "Traffic signal with the green light flashing"
        case .crossingLights: "Railway crossing sign above two flashing red lights on a post"
        case .allWayStop: "Intersection seen from above with a stop sign on every corner, and two cars stopped on different roads"
        case .blockedIntersection: "Intersection seen from above with a line of cars stopped in the middle of it, a green light, and a car waiting before the intersection"
        case .passingCyclist: "Two-lane road seen from above with a cyclist near the right edge and a car moving out to pass"
        case .fireHydrant: "Street seen from above with a fire hydrant on the sidewalk, parked cars along the curb, and a car looking for a space"
        case .parkedDownhill: "Car parked facing down a steep hill beside the curb, seen from the side"
        case .snowPlow: "Snowy road seen from above with a snow plow showing flashing blue lights, and a car behind it"
        case .wheelsOffEdge: "Road seen from above with a car whose right wheels have dropped onto the gravel shoulder"
        case .truckWideTurn: "Road seen from above with a large truck signalling right while it swings left before a side road, and a car behind it"
        case .behindTruck: "Road seen from above with a car following close behind a large truck"
        case .passStreetcar: "Two-way road seen from above with a moving streetcar on tracks in your direction, and a car behind it"
        case .motorcycleLane: "Two lanes seen from above with a motorcycle in the middle of the right lane, and a car behind it"
        case .horseBuggy: "Two-lane road seen from above with a horse-drawn buggy near the right edge, and a car behind it"
        case .greenLightCar: "Road seen from above with a car behind yours showing a flashing green light"
        case .crossingGuard: "Road seen from above with a crossing guard holding a stop sign in the crosswalk, children crossing, and a car stopped before it"
        case .crossingAtGreen: "Intersection seen from above with a green light, people still crossing in front of a waiting car"
        case .hovLane: "Three lanes seen from above with white diamond shapes painted in the left lane"
        case .nightGlare: "Road at night seen from above with an oncoming car shining bright headlights toward your car"
        case .moose: "Moose standing on the road ahead of a car, seen from the side"
        case .twoWayLeftTurn: "Road seen from above with a centre lane between solid and broken yellow lines, and left-turn arrows painted in both directions"
        }
    }
}

/// Draws a sign on a 200-point canvas and scales it to the requested size.
struct RoadSignView: View {
    let sign: RoadSign
    var size: CGFloat = 200

    var body: some View {
        RoadSignFace(sign: sign)
            .foregroundStyle(.black)
            .frame(width: 200, height: 200)
            .scaleEffect(size / 200)
            .frame(width: size, height: size)
            .environment(\.colorScheme, .light)
            .environment(\.layoutDirection, .leftToRight)
            .dynamicTypeSize(.large)
            .accessibilityElement(children: .ignore)
            .accessibilityAddTraits(.isImage)
            .accessibilityLabel(sign.appearance)
    }

}

private struct RoadSignFace: View {
    let sign: RoadSign
    var mirrored = false
    var tint: Color = .signYellow

    var body: some View { face.scaleEffect(x: mirrored ? -1 : 1) }

    @ViewBuilder private var face: some View {
        switch sign {
        case .stop:
            ZStack {
                Octagon().fill(.white).frame(width: 188, height: 188)
                Octagon().fill(Color.signRed).frame(width: 176, height: 176)
                Text("STOP").font(.system(size: 56, weight: .heavy).width(.condensed)).foregroundStyle(.white)
            }
        case .yield:
            ZStack {
                Triangle().rotation(.degrees(180)).rounded(12, .signRed)
                    .frame(width: 172, height: 150)
                Triangle().rotation(.degrees(180)).fill(.white).frame(width: 106, height: 92).offset(y: -10)
            }
        case .schoolZone:
            ZStack {
                Pentagon().rounded(10, .signLime).frame(width: 164, height: 164)
                Pentagon().stroke(.black, lineWidth: 5).frame(width: 152, height: 152)
                HStack(alignment: .bottom, spacing: 2) {
                    Image(systemName: "figure.walk").font(.system(size: 78, weight: .bold))
                    Image(systemName: "figure.walk").font(.system(size: 60, weight: .bold))
                }.offset(y: 16)
            }
        case .railway:
            ZStack {
                ForEach([45.0, -45.0], id: \.self) { angle in
                    Rectangle().fill(Color.signRed).frame(width: 210, height: 44).rotationEffect(.degrees(angle))
                }
                ForEach([45.0, -45.0], id: \.self) { angle in
                    Rectangle().fill(.white).frame(width: 196, height: 30).rotationEffect(.degrees(angle))
                }
            }
        case .doNotEnter:
            Plate {
                Circle().fill(Color.signRed).frame(width: 156)
                Rectangle().fill(.white).frame(width: 118, height: 28)
            }
        case .noParking: Prohibited { Text("P").font(.system(size: 104, weight: .bold)) }
        case .noLeftTurn: Prohibited { TurnArrow().scaleEffect(x: -1) }
        case .noRightTurn: Prohibited { TurnArrow() }
        case .noStraight: Prohibited { UpArrow().frame(width: 52, height: 100) }
        case .noUTurn: Prohibited { UTurnArrow() }
        case .noBicycles: Prohibited { Image(systemName: "bicycle").font(.system(size: 72, weight: .medium)) }
        case .noPedestrians: Prohibited { Image(systemName: "figure.walk").font(.system(size: 92, weight: .bold)) }
        case .noPassing:
            Prohibited {
                HStack(spacing: 6) {
                    Image(systemName: "car.rear.fill").foregroundStyle(Color.signRed)
                    Image(systemName: "car.rear.fill")
                }.font(.system(size: 46))
            }
        case .keepRight:
            Plate(width: 140) {
                Lines { p in
                    p.move(to: CGPoint(x: 72, y: 165))
                    p.addLine(to: CGPoint(x: 72, y: 140))
                    p.addCurve(to: CGPoint(x: 124, y: 72), control1: CGPoint(x: 72, y: 108), control2: CGPoint(x: 124, y: 112))
                }.stroke(style: StrokeStyle(lineWidth: 15))
                Triangle().frame(width: 40, height: 36).position(x: 124, y: 58)
                UnevenRoundedRectangle(topLeadingRadius: 14, bottomLeadingRadius: 0, bottomTrailingRadius: 0, topTrailingRadius: 14)
                    .frame(width: 28, height: 62).position(x: 78, y: 66)
            }
        case .oneWay:
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(.black).frame(width: 196, height: 78)
                ArrowRight().fill(.white).frame(width: 176, height: 56)
                Text("ONE WAY").font(.system(size: 24, weight: .heavy)).offset(x: -12)
            }
        case .bikeRoute:
            Plate {
                Circle().stroke(Color.signGreen, lineWidth: 14).frame(width: 142)
                Image(systemName: "bicycle").font(.system(size: 70, weight: .medium))
            }
        case .maximumSpeed:
            Plate(width: 146) {
                VStack(spacing: -4) {
                    Text("MAXIMUM").font(.system(size: 24, weight: .bold))
                    Text("50").font(.system(size: 104, weight: .bold))
                }
            }
        case .twoWayLeft:
            Plate(width: 150) {
                CenterTurn()
                CenterTurn().rotationEffect(.degrees(180))
            }
        case .lightsAhead:
            Diamond {
                VStack(spacing: 7) {
                    Circle().fill(Color.signRed).frame(width: 27)
                    Circle().fill(Color.signYellow).frame(width: 27)
                    Circle().fill(Color.signGreen).frame(width: 27)
                }
                .padding(9)
                .background(.black, in: RoundedRectangle(cornerRadius: 10))
            }
        case .stopAhead:
            Diamond {
                VStack(spacing: 6) {
                    UpArrow().frame(width: 30, height: 42)
                    ZStack {
                        Octagon().fill(.white).frame(width: 66, height: 66)
                        Octagon().fill(Color.signRed).frame(width: 60, height: 60)
                    }
                }
            }
        case .slippery:
            Diamond {
                Image(systemName: "car.rear.fill").font(.system(size: 50)).rotationEffect(.degrees(-10)).offset(y: -30)
                Lines { p in
                    for x in [80.0, 112.0] {
                        p.move(to: CGPoint(x: x, y: 104))
                        p.addCurve(to: CGPoint(x: x, y: 152), control1: CGPoint(x: x + 30, y: 122), control2: CGPoint(x: x - 26, y: 132))
                    }
                }.stroke(style: StrokeStyle(lineWidth: 7, lineCap: .round))
            }
        case .hill:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 48, y: 92))
                    p.addLine(to: CGPoint(x: 152, y: 134))
                    p.addLine(to: CGPoint(x: 48, y: 134))
                    p.closeSubpath()
                }
                Image(systemName: "truck.box.fill").font(.system(size: 46)).rotationEffect(.degrees(22)).offset(x: 9, y: -17)
            }
        case .bump:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 36, y: 118))
                    p.addCurve(to: CGPoint(x: 100, y: 118), control1: CGPoint(x: 56, y: 70), control2: CGPoint(x: 80, y: 70))
                    p.addCurve(to: CGPoint(x: 164, y: 118), control1: CGPoint(x: 120, y: 70), control2: CGPoint(x: 144, y: 70))
                    p.closeSubpath()
                }
            }
        case .rightLaneEnds:
            Diamond(color: tint) {
                Lines { p in
                    p.move(to: CGPoint(x: 72, y: 148)); p.addLine(to: CGPoint(x: 72, y: 54))
                    p.move(to: CGPoint(x: 134, y: 146)); p.addLine(to: CGPoint(x: 134, y: 116))
                    p.addLine(to: CGPoint(x: 106, y: 82)); p.addLine(to: CGPoint(x: 106, y: 48))
                }.stroke(style: StrokeStyle(lineWidth: 10, lineJoin: .round))
                Lines { p in
                    p.move(to: CGPoint(x: 100, y: 148)); p.addLine(to: CGPoint(x: 100, y: 104))
                }.stroke(style: StrokeStyle(lineWidth: 6, dash: [11, 8]))
            }
        case .winding:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 100, y: 158))
                    p.addCurve(to: CGPoint(x: 100, y: 106), control1: CGPoint(x: 72, y: 142), control2: CGPoint(x: 76, y: 122))
                    p.addCurve(to: CGPoint(x: 100, y: 62), control1: CGPoint(x: 126, y: 90), control2: CGPoint(x: 122, y: 76))
                }.stroke(style: StrokeStyle(lineWidth: 14))
                Triangle().frame(width: 36, height: 30).rotationEffect(.degrees(-42)).position(x: 89, y: 52)
            }
        case .sharpTurn: Diamond { TurnArrow() }
        case .merge:
            Diamond {
                UpArrow().frame(width: 42, height: 106)
                Lines { p in
                    p.move(to: CGPoint(x: 138, y: 142))
                    p.addCurve(to: CGPoint(x: 104, y: 92), control1: CGPoint(x: 138, y: 114), control2: CGPoint(x: 106, y: 116))
                }.stroke(style: StrokeStyle(lineWidth: 12))
            }
        case .roundabout:
            Diamond {
                ForEach(0..<3) { i in
                    ZStack {
                        Circle().trim(from: 0.04, to: 0.24).stroke(.black, lineWidth: 11).frame(width: 82)
                        // Points counter-clockwise, at the start of each arc.
                        Triangle().frame(width: 28, height: 22).offset(x: 41, y: 2)
                    }
                    .rotationEffect(.degrees(Double(i) * 120))
                }
            }
        case .pedestrians: Diamond { Image(systemName: "figure.walk").font(.system(size: 100, weight: .bold)) }
        case .railwayAhead:
            Diamond {
                Rectangle().frame(width: 14, height: 116)
                VStack(spacing: 12) {
                    Rectangle().frame(width: 104, height: 6)
                    Rectangle().frame(width: 104, height: 6)
                }
                HStack(spacing: 11) {
                    ForEach(0..<7) { _ in Rectangle().frame(width: 5, height: 34) }
                }
            }
        case .roadWork: Diamond(color: .signOrange) { Digger() }
        case .detour:
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(Color.signOrange).frame(width: 188, height: 128)
                RoundedRectangle(cornerRadius: 5).stroke(.black, lineWidth: 4).frame(width: 176, height: 116)
                VStack(spacing: 8) {
                    Text("DETOUR").font(.system(size: 34, weight: .heavy))
                    ArrowRight().frame(width: 124, height: 42)
                }
            }
        case .slowMoving:
            ZStack {
                Triangle().rounded(16, .signRed).frame(width: 166, height: 144)
                Triangle().fill(Color.signOrange).frame(width: 112, height: 97).offset(y: 13)
            }
        case .noTrucks:
            Prohibited { Image(systemName: "truck.box.fill").font(.system(size: 66)) }
        case .noRightOnRed:
            Plate(width: 140) {
                ZStack {
                    TurnArrow().scaleEffect(0.62)
                    Rectangle().fill(Color.signRed).frame(width: 88, height: 9).rotationEffect(.degrees(45))
                    Circle().stroke(Color.signRed, lineWidth: 10).frame(width: 92)
                }.offset(y: -34)
                VStack(spacing: 3) {
                    Circle().fill(Color.signRed).frame(width: 15)
                    Circle().fill(Color(white: 0.45)).frame(width: 15)
                    Circle().fill(Color(white: 0.45)).frame(width: 15)
                }.padding(4).background(.black, in: RoundedRectangle(cornerRadius: 5)).offset(y: 51)
            }
        case .keepLeft:
            AnyView(RoadSignFace(sign: .keepRight, mirrored: true))
        case .rightTurnOnly:
            Plate {
                Circle().stroke(Color.signGreen, lineWidth: 14).frame(width: 142)
                TurnArrow().scaleEffect(0.9)
            }
        case .parkingAllowed:
            Plate {
                Circle().stroke(Color.signGreen, lineWidth: 14).frame(width: 142)
                Text("P").font(.system(size: 96, weight: .bold))
            }
        case .hospital:
            ZStack {
                RoundedRectangle(cornerRadius: 12).fill(Color.signBlue).frame(width: 176, height: 176)
                Text("H").font(.system(size: 130, weight: .bold)).foregroundStyle(.white)
            }
        case .wrongWay:
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(Color.signRed).frame(width: 194, height: 124)
                RoundedRectangle(cornerRadius: 5).stroke(.white, lineWidth: 4).frame(width: 182, height: 112)
                VStack(spacing: -4) { Text("WRONG"); Text("WAY") }.font(.system(size: 42, weight: .heavy)).foregroundStyle(.white)
            }
        case .bicycleCrossing:
            Diamond { Image(systemName: "bicycle").font(.system(size: 76, weight: .medium)) }
        case .crossroad:
            Diamond {
                Rectangle().frame(width: 18, height: 112)
                Rectangle().frame(width: 112, height: 18)
            }
        case .tIntersection:
            Diamond {
                Rectangle().frame(width: 104, height: 18).offset(y: -24)
                Rectangle().frame(width: 18, height: 80).offset(y: 16)
            }
        case .sideRoad:
            Diamond {
                Rectangle().frame(width: 18, height: 112)
                Rectangle().frame(width: 52, height: 14).offset(x: 28)
            }
        case .narrowBridge:
            Diamond {
                ForEach([1.0, -1.0], id: \.self) { side in
                    Lines { p in
                        p.move(to: CGPoint(x: 134, y: 146)); p.addLine(to: CGPoint(x: 117, y: 124))
                        p.addLine(to: CGPoint(x: 117, y: 76)); p.addLine(to: CGPoint(x: 134, y: 54))
                    }.stroke(style: StrokeStyle(lineWidth: 11)).frame(width: 200, height: 200).scaleEffect(x: side)
                }
            }
        case .pavementNarrows:
            Diamond {
                ForEach([1.0, -1.0], id: \.self) { side in
                    Lines { p in
                        p.move(to: CGPoint(x: 137, y: 144)); p.addLine(to: CGPoint(x: 137, y: 112))
                        p.addLine(to: CGPoint(x: 116, y: 84)); p.addLine(to: CGPoint(x: 116, y: 50))
                    }.stroke(style: StrokeStyle(lineWidth: 11)).frame(width: 200, height: 200).scaleEffect(x: side)
                }
            }
        case .lowClearance:
            Diamond {
                VStack(spacing: 4) {
                    Triangle().rotation(.degrees(180)).frame(width: 30, height: 22)
                    Text("3.9 m").font(.system(size: 40, weight: .bold))
                    Triangle().frame(width: 30, height: 22)
                }
            }
        case .chevron:
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(Color.signYellow).frame(width: 136, height: 180)
                Polyline([(66, 24), (102, 24), (148, 100), (102, 176), (66, 176), (112, 100)])
            }
        case .slightCurve:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 84, y: 152))
                    p.addCurve(to: CGPoint(x: 114, y: 76), control1: CGPoint(x: 84, y: 118), control2: CGPoint(x: 94, y: 100))
                }.stroke(style: StrokeStyle(lineWidth: 16))
                Triangle().frame(width: 42, height: 34).rotationEffect(.degrees(40)).position(x: 124, y: 64)
            }
        case .doubleCurve:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 80, y: 154)); p.addLine(to: CGPoint(x: 80, y: 134))
                    p.addCurve(to: CGPoint(x: 118, y: 76), control1: CGPoint(x: 80, y: 104), control2: CGPoint(x: 118, y: 108))
                }.stroke(style: StrokeStyle(lineWidth: 16))
                Triangle().frame(width: 42, height: 34).position(x: 118, y: 62)
            }
        case .twoWayTraffic:
            Diamond {
                HStack(spacing: 12) {
                    UpArrow().rotation(.degrees(180)).frame(width: 34, height: 92)
                    UpArrow().frame(width: 34, height: 92)
                }
            }
        case .dividedBegins:
            Diamond { DividedRoad() }
        case .dividedEnds:
            Diamond { DividedRoad().rotationEffect(.degrees(180)) }
        case .truckEntrance:
            Diamond { Image(systemName: "truck.box.fill").font(.system(size: 68)) }
        case .fallingRock:
            Diamond {
                Polyline([(46, 134), (62, 74), (78, 96), (92, 134)])
                Circle().frame(width: 17).position(x: 90, y: 82)
                Circle().frame(width: 13).position(x: 110, y: 100)
                Circle().frame(width: 19).position(x: 116, y: 124)
                Circle().frame(width: 12).position(x: 138, y: 118)
            }
        case .flagger:
            Diamond(color: .signOrange) {
                Image(systemName: "figure.stand").font(.system(size: 92, weight: .bold)).offset(x: 14, y: 4)
                Rectangle().frame(width: 5, height: 92).offset(x: -26, y: 6)
                Octagon().frame(width: 34, height: 34).offset(x: -26, y: -36)
                Rectangle().frame(width: 28, height: 7).offset(x: -14, y: 2)
            }
        case .laneClosed:
            AnyView(RoadSignFace(sign: .rightLaneEnds, tint: .signOrange))
        case .reservedLane:
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(.black).frame(width: 140, height: 184)
                Lines { p in
                    p.move(to: CGPoint(x: 100, y: 24)); p.addLine(to: CGPoint(x: 126, y: 66))
                    p.addLine(to: CGPoint(x: 100, y: 108)); p.addLine(to: CGPoint(x: 74, y: 66)); p.closeSubpath()
                }.stroke(.white, lineWidth: 9)
                UpArrow().rotation(.degrees(180)).fill(.white).frame(width: 40, height: 48).offset(y: 48)
            }
        case .accessibleParking:
            Plate(width: 130) {
                VStack(spacing: 8) {
                    Text("P").font(.system(size: 60, weight: .bold)).foregroundStyle(Color.signGreen)
                    Image(systemName: "figure.roll").font(.system(size: 58, weight: .semibold)).foregroundStyle(.white)
                        .frame(width: 78, height: 78).background(Color.signBlue, in: RoundedRectangle(cornerRadius: 8))
                }
            }
        case .laneUse:
            Plate {
                TurnArrow().scaleEffect(x: -0.8, y: 0.8).offset(x: -40)
                Rectangle().frame(width: 4, height: 174)
                UpArrow().frame(width: 40, height: 100).offset(x: 44)
            }
        case .handLeft:
            HandSignal(end: CGPoint(x: 14, y: 96))
        case .handRight:
            HandSignal(end: CGPoint(x: 34, y: 46))
        case .handStop:
            HandSignal(end: CGPoint(x: 34, y: 142))
        case .curveAdvisory:
            VStack(spacing: -8) {
                AnyView(RoadSignFace(sign: .slightCurve)).scaleEffect(0.74).frame(width: 148, height: 148)
                Tab { Text("40 km/h").font(.system(size: 24, weight: .bold)) }
            }.frame(width: 200, height: 200)
        case .snowyStop:
            ZStack {
                Octagon().fill(.white).frame(width: 188, height: 188)
                Octagon().fill(Color.signRed).frame(width: 176, height: 176)
                ZStack {
                    ForEach(Array(Snow.drifts.enumerated()), id: \.offset) { _, d in
                        Circle().fill(Color(red: 0.78, green: 0.84, blue: 0.9)).frame(width: d.2).position(x: d.0 + 2, y: d.1 + 4)
                    }
                    ForEach(Array(Snow.drifts.enumerated()), id: \.offset) { _, d in
                        Circle().fill(.white).frame(width: d.2).position(x: d.0, y: d.1)
                    }
                }.frame(width: 200, height: 200).mask(Octagon().frame(width: 176, height: 176))
            }
        case .communitySafetyZone:
            Plate(width: 164) {
                VStack(spacing: 4) {
                    Text("COMMUNITY").font(.system(size: 27, weight: .heavy).width(.condensed))
                    Text("SAFETY").font(.system(size: 44, weight: .heavy).width(.condensed))
                    Text("ZONE").font(.system(size: 44, weight: .heavy).width(.condensed))
                }
            }
        case .schoolBusAhead:
            Diamond { SchoolBus() }
        case .deerCrossing:
            Diamond { Deer().offset(y: 8) }
        case .arrowBoard:
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(.black).frame(width: 196, height: 124)
                RoundedRectangle(cornerRadius: 7).stroke(Color(white: 0.35), lineWidth: 3).frame(width: 186, height: 114)
                ForEach(Array(ArrowLights.points.enumerated()), id: \.offset) { _, p in
                    Circle().fill(Color.signYellow).frame(width: 14).shadow(color: Color.signYellow, radius: 4).position(x: p.0, y: p.1)
                }
            }.frame(width: 200, height: 200)
        case .shareTheRoad:
            VStack(spacing: -8) {
                Diamond {
                    VStack(spacing: 0) {
                        Image(systemName: "bicycle").font(.system(size: 50, weight: .medium))
                        Image(systemName: "car.side.fill").font(.system(size: 44))
                    }
                }.scaleEffect(0.74).frame(width: 148, height: 148)
                Tab(width: 150) {
                    VStack(spacing: -3) {
                        Text("SHARE THE").font(.system(size: 17, weight: .heavy))
                        Text("ROAD").font(.system(size: 17, weight: .heavy))
                    }
                }
            }.frame(width: 200, height: 200)
        case .hazardMarker:
            ZStack {
                ZStack {
                    Rectangle().fill(Color.signYellow)
                    ForEach(-5..<6) { i in
                        Rectangle().fill(.black).frame(width: 20, height: 320).rotationEffect(.degrees(-45)).offset(y: CGFloat(i) * 40)
                    }
                }
                .frame(width: 76, height: 188).clipShape(RoundedRectangle(cornerRadius: 8))
                RoundedRectangle(cornerRadius: 8).stroke(.black, lineWidth: 4).frame(width: 76, height: 188)
            }.frame(width: 200, height: 200)
        case .schoolZoneSpeed:
            Plate(width: 150) {
                VStack(spacing: 0) {
                    HStack {
                        Beacon(); Spacer(); Beacon()
                    }.frame(width: 120).padding(.bottom, 4)
                    Text("SCHOOL ZONE").font(.system(size: 19, weight: .heavy).width(.condensed))
                    Text("MAXIMUM").font(.system(size: 16, weight: .bold)).padding(.top, 2)
                    Text("40").font(.system(size: 66, weight: .bold)).padding(.vertical, -8)
                    Text("WHEN FLASHING").font(.system(size: 15, weight: .heavy).width(.condensed))
                }
            }
        case .uncontrolledIntersection:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 70, height: 200)
                Rectangle().fill(Color.road).frame(width: 200, height: 70)
                Lines { p in
                    for (a, b) in [((100.0, 0.0), (100.0, 60.0)), ((100.0, 140.0), (100.0, 200.0)), ((0.0, 100.0), (60.0, 100.0)), ((140.0, 100.0), (200.0, 100.0))] {
                        p.move(to: CGPoint(x: a.0, y: a.1)); p.addLine(to: CGPoint(x: b.0, y: b.1))
                    }
                }.stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [12, 9]))
                TopCar(color: .signBlue).position(x: 117, y: 166)
                TopCar(color: .signRed).rotationEffect(.degrees(90)).position(x: 34, y: 117)
            }
        case .transitSignal:
            SignalHead(count: 3) { i in
                if i == 0 { Capsule().fill(.white).frame(width: 11, height: 38).shadow(color: .white, radius: 4) }
            }
        case .pedestrianHand:
            ZStack {
                RoundedRectangle(cornerRadius: 14).fill(Color(white: 0.12)).frame(width: 150, height: 150)
                RoundedRectangle(cornerRadius: 8).fill(.black).frame(width: 124, height: 124)
                Image(systemName: "hand.raised.fill").font(.system(size: 84))
                    .foregroundStyle(Color.signOrange).shadow(color: .signOrange, radius: 5)
            }.frame(width: 200, height: 200)
        case .yellowArrow:
            SignalHead(count: 3) { i in
                if i == 1 {
                    TurnArrow().scaleEffect(x: -0.42, y: 0.42).offset(x: 3, y: -3).frame(width: 46, height: 46)
                        .foregroundStyle(Color.signYellow).shadow(color: .signYellow, radius: 4)
                }
            }
        case .bikeBox:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 130, height: 200)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: -61)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: 61)
                HStack(spacing: 9) { ForEach(0..<6) { _ in Rectangle().fill(.white).frame(width: 11, height: 24) } }.position(x: 100, y: 18)
                Rectangle().fill(Color(red: 0.16, green: 0.62, blue: 0.33)).frame(width: 118, height: 62).position(x: 100, y: 72)
                Image(systemName: "bicycle").font(.system(size: 46, weight: .semibold)).foregroundStyle(.white).position(x: 100, y: 72)
                Rectangle().fill(.white).frame(width: 118, height: 7).position(x: 100, y: 107)
                TopCar(color: .signBlue).position(x: 100, y: 152)
            }
        case .sharrow:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 130, height: 200)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: 61)
                Lines { p in
                    p.move(to: CGPoint(x: 39, y: 0)); p.addLine(to: CGPoint(x: 39, y: 200))
                }.stroke(.white, style: StrokeStyle(lineWidth: 4, dash: [16, 12]))
                Lines { p in
                    for y in [48.0, 78.0] {
                        p.move(to: CGPoint(x: 72, y: y + 18)); p.addLine(to: CGPoint(x: 100, y: y)); p.addLine(to: CGPoint(x: 128, y: y + 18))
                    }
                }.stroke(.white, style: StrokeStyle(lineWidth: 10, lineJoin: .miter))
                Image(systemName: "bicycle").font(.system(size: 56, weight: .semibold)).foregroundStyle(.white)
                    .position(x: 100, y: 142)
            }
        case .laneEnding:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 150, height: 200)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: -71)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: 71)
                Lines { p in
                    p.move(to: CGPoint(x: 100, y: 0)); p.addLine(to: CGPoint(x: 100, y: 200))
                }.stroke(.white, style: StrokeStyle(lineWidth: 11, dash: [12, 8]))
                TopCar(color: .signBlue).position(x: 63, y: 70)
                TopCar(color: .signRed).position(x: 137, y: 140)
            }
        case .schoolBusBehind:
            RoadScene {
                TwoWayRoad()
                TopBus(flashing: true).position(x: 130, y: 70)
                TopCar(color: .signBlue).position(x: 130, y: 170)
            }
        case .schoolBusFront:
            RoadScene {
                TwoWayRoad()
                TopBus(flashing: true).position(x: 130, y: 118)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 70, y: 36)
            }
        case .schoolBusMedian:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 180, height: 200)
                Rectangle().fill(Color.grass).frame(width: 36, height: 200)
                ForEach([-90.0, -18.0, 18.0, 90.0], id: \.self) { x in Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: x) }
                TopBus(flashing: true).position(x: 154, y: 96)
                TopCar(color: .signBlue).position(x: 154, y: 182)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 46, y: 70)
            }
        case .pedestrianCrossover:
            RoadScene {
                TwoWayRoad()
                Rectangle().fill(.white).frame(width: 120, height: 4).position(x: 100, y: 46)
                Rectangle().fill(.white).frame(width: 120, height: 4).position(x: 100, y: 84)
                CrossMark().position(x: 130, y: 112)
                CrossMark().position(x: 70, y: 18)
                Image(systemName: "figure.walk").font(.system(size: 30, weight: .bold)).position(x: 84, y: 65)
                TopCar(color: .signBlue).position(x: 130, y: 166)
            }
        case .streetcarStop:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 170, height: 200).position(x: 85, y: 100)
                Rectangle().fill(Color.signYellow).frame(width: 4, height: 200).position(x: 48, y: 100)
                Rectangle().fill(.white).frame(width: 3, height: 200).position(x: 170, y: 100)
                Lines { p in
                    for x in [68.0, 92.0] { p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: 200)) }
                }.stroke(Color(white: 0.7), lineWidth: 3)
                Streetcar().position(x: 80, y: 82)
                ForEach([(118.0, 62.0), (138.0, 92.0), (156.0, 70.0)], id: \.0) { p in
                    Image(systemName: "figure.walk").font(.system(size: 22, weight: .bold)).position(x: p.0, y: p.1)
                }
                TopCar(color: .signBlue).position(x: 140, y: 176)
            }
        case .busBay:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 120, height: 200).position(x: 78, y: 100)
                Rectangle().fill(Color.road).frame(width: 44, height: 124).position(x: 158, y: 100)
                Rectangle().fill(Color.signYellow).frame(width: 4, height: 200).position(x: 78, y: 100)
                Lines { p in
                    p.move(to: CGPoint(x: 138, y: 0)); p.addLine(to: CGPoint(x: 138, y: 38))
                    p.move(to: CGPoint(x: 138, y: 162)); p.addLine(to: CGPoint(x: 138, y: 200))
                }.stroke(.white, lineWidth: 3)
                TopBus(color: Color(white: 0.96), length: 100, leftSignal: true).position(x: 158, y: 98)
                TopCar(color: .signBlue).position(x: 109, y: 158)
            }
        case .yellowLight:
            SignalHead(count: 3) { i in if i == 1 { LitLens(color: .signYellow) } }
        case .flashingRed:
            SignalHead(count: 3) { i in if i == 0 { LitLens(color: .signRed, flashing: true) } }
        case .darkSignal:
            SignalHead(count: 3) { _ in EmptyView() }
        case .solidLineLeft:
            RoadScene { CentreLineRoad(solidOnYourSide: true) }
        case .brokenLineLeft:
            RoadScene { CentreLineRoad(solidOnYourSide: false) }
        case .roundaboutEntry:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 50, height: 200)
                Rectangle().fill(Color.road).frame(width: 200, height: 50).position(x: 100, y: 86)
                Circle().stroke(Color.road, lineWidth: 40).frame(width: 100).position(x: 100, y: 86)
                Circle().fill(Color.grass).frame(width: 60).position(x: 100, y: 86)
                Rectangle().fill(.white).frame(width: 25, height: 4).position(x: 112, y: 160)
                TopCar(color: .signRed).scaleEffect(0.8).rotationEffect(.degrees(180)).position(x: 50, y: 92)
                TopCar(color: .signBlue).scaleEffect(0.8).position(x: 112, y: 184)
            }
        case .railwayGate:
            RoadScene {
                TwoWayRoad()
                HStack(spacing: 8) { ForEach(0..<17) { _ in Rectangle().fill(Color(red: 0.45, green: 0.33, blue: 0.22)).frame(width: 5, height: 34) } }.position(x: 100, y: 56)
                Lines { p in
                    for y in [46.0, 66.0] { p.move(to: CGPoint(x: 0, y: y)); p.addLine(to: CGPoint(x: 200, y: y)) }
                }.stroke(Color(white: 0.75), lineWidth: 3)
                Train().position(x: 60, y: 56)
                GateArm().position(x: 130, y: 96)
                GateArm().rotationEffect(.degrees(180)).position(x: 70, y: 16)
                TopCar(color: .signBlue).position(x: 130, y: 166)
            }
        case .emergencyBehind:
            RoadScene {
                TwoWayRoad()
                TopCar(color: .signBlue).position(x: 130, y: 64)
                Ambulance().position(x: 130, y: 156)
            }
        case .stoppedEmergency:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 130, height: 200).position(x: 85, y: 100)
                Rectangle().fill(Color(white: 0.6)).frame(width: 46, height: 200).position(x: 173, y: 100)
                Rectangle().fill(.white).frame(width: 3, height: 200).position(x: 21, y: 100)
                Rectangle().fill(.white).frame(width: 3, height: 200).position(x: 150, y: 100)
                Lines { p in p.move(to: CGPoint(x: 85, y: 0)); p.addLine(to: CGPoint(x: 85, y: 200)) }
                    .stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [14, 10]))
                TopCar(color: Color(white: 0.12), lights: true).position(x: 173, y: 66)
                TopCar(color: .signBlue).position(x: 118, y: 160)
            }
        case .workZoneLane:
            RoadScene {
                TwoWayRoad()
                ForEach(Array(Cone.places.enumerated()), id: \.offset) { _, p in Cone().position(x: p.0, y: p.1) }
                TopCar(color: .signBlue).position(x: 130, y: 166)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 70, y: 70)
            }
        case .chevronGroup:
            ZStack {
                ForEach([36.0, 100.0, 164.0], id: \.self) { x in
                    Rectangle().fill(Color(white: 0.4)).frame(width: 6, height: 80).position(x: x, y: 148)
                    RoadSignFace(sign: .chevron).frame(width: 200, height: 200).scaleEffect(0.36).position(x: x, y: 84)
                }
            }.frame(width: 200, height: 200)
        case .noStopping:
            Plate(width: 168) {
                ZStack {
                    Octagon().fill(.black).frame(width: 64, height: 64)
                    Octagon().stroke(.white, lineWidth: 2.5).frame(width: 55, height: 55)
                    Rectangle().fill(Color.signRed).frame(width: 110, height: 11).rotationEffect(.degrees(45))
                    Circle().stroke(Color.signRed, lineWidth: 12).frame(width: 112)
                }.offset(y: -16)
                HStack(spacing: 44) {
                    Image(systemName: "arrow.left"); Image(systemName: "arrow.right")
                }.font(.system(size: 26, weight: .heavy)).offset(y: 64)
            }
        case .snowmobileRoute:
            Plate {
                Circle().stroke(Color.signGreen, lineWidth: 14).frame(width: 142)
                Snowmobile().scaleEffect(0.78)
            }
        case .liftBridge:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 62, y: 128))
                    for i in 0..<6 { let x = 62 + CGFloat(i) * 13; p.addQuadCurve(to: CGPoint(x: x + 13, y: 128), control: CGPoint(x: x + 6.5, y: i % 2 == 0 ? 120 : 136)) }
                }.stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round))
                Rectangle().frame(width: 26, height: 9).position(x: 67, y: 104)
                Rectangle().frame(width: 8, height: 16).position(x: 74, y: 114)
                Rectangle().frame(width: 26, height: 9).position(x: 133, y: 104)
                Rectangle().frame(width: 8, height: 16).position(x: 126, y: 114)
                Lines { p in
                    // a truss span tilted up from its left end
                    p.move(to: CGPoint(x: 80, y: 100)); p.addLine(to: CGPoint(x: 128, y: 78))
                    p.move(to: CGPoint(x: 86, y: 86)); p.addLine(to: CGPoint(x: 122, y: 69))
                    p.move(to: CGPoint(x: 80, y: 100)); p.addLine(to: CGPoint(x: 86, y: 86))
                    p.addLine(to: CGPoint(x: 96, y: 95)); p.addLine(to: CGPoint(x: 104, y: 78))
                    p.addLine(to: CGPoint(x: 112, y: 86)); p.addLine(to: CGPoint(x: 122, y: 69)); p.addLine(to: CGPoint(x: 128, y: 78))
                }.stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
            }
        case .exitNumber:
            ZStack {
                RoundedRectangle(cornerRadius: 6).fill(Color.signGreen).frame(width: 62, height: 32).position(x: 158, y: 54)
                RoundedRectangle(cornerRadius: 4).stroke(.white, lineWidth: 2).frame(width: 54, height: 24).position(x: 158, y: 54)
                Text("52").font(.system(size: 20, weight: .bold)).foregroundStyle(.white).position(x: 158, y: 54)
                RoundedRectangle(cornerRadius: 8).fill(Color.signGreen).frame(width: 192, height: 108).position(x: 100, y: 124)
                RoundedRectangle(cornerRadius: 6).stroke(.white, lineWidth: 2.5).frame(width: 182, height: 98).position(x: 100, y: 124)
                VStack(spacing: 1) {
                    Text("King St.").font(.system(size: 30, weight: .bold))
                    Text("Newtown").font(.system(size: 21, weight: .semibold))
                    Text("1 km").font(.system(size: 16, weight: .semibold))
                }.foregroundStyle(.white).position(x: 100, y: 124)
            }.frame(width: 200, height: 200)
        case .fireTruckEntrance:
            Diamond {
                Lines { p in
                    p.move(to: CGPoint(x: 64, y: 72)); p.addLine(to: CGPoint(x: 64, y: 128))
                    p.move(to: CGPoint(x: 78, y: 62)); p.addLine(to: CGPoint(x: 78, y: 86)); p.addLine(to: CGPoint(x: 88, y: 86))
                    p.move(to: CGPoint(x: 78, y: 138)); p.addLine(to: CGPoint(x: 78, y: 114)); p.addLine(to: CGPoint(x: 88, y: 114))
                }.stroke(style: StrokeStyle(lineWidth: 5))
                FireTruck().position(x: 130, y: 100)
            }
        case .schoolBusLoading:
            Plate(width: 136) {
                VStack(spacing: 0) {
                    ForEach(["SCHOOL", "BUS", "LOADING", "ZONE"], id: \.self) { Text($0).font(.system(size: 28, weight: .heavy).width(.condensed)) }
                    Image(systemName: "arrow.right").font(.system(size: 32, weight: .heavy)).padding(.top, 4)
                }
            }
        case .waterOverRoad:
            Diamond {
                ForEach([72.0, 128.0], id: \.self) { y in
                    Rectangle().frame(width: 30, height: 30).position(x: 100, y: y)
                    Rectangle().fill(Color.signYellow).frame(width: 4, height: 14).position(x: 100, y: y)
                }
                Lines { p in
                    for y in [92.0, 104.0] {
                        p.move(to: CGPoint(x: 58, y: y))
                        for i in 0..<7 { let x = 58 + CGFloat(i) * 12; p.addQuadCurve(to: CGPoint(x: x + 12, y: y), control: CGPoint(x: x + 6, y: i % 2 == 0 ? y - 7 : y + 7)) }
                    }
                }.stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round))
            }
        case .longVehicle:
            ZStack {
                RoundedRectangle(cornerRadius: 5).fill(Color.signYellow).frame(width: 194, height: 66)
                RoundedRectangle(cornerRadius: 3).stroke(.black, lineWidth: 2).frame(width: 186, height: 58)
                UnevenRoundedRectangle(topLeadingRadius: 5, bottomLeadingRadius: 1, bottomTrailingRadius: 1, topTrailingRadius: 1)
                    .frame(width: 18, height: 20).position(x: 22, y: 95)
                Rectangle().frame(width: 72, height: 24).position(x: 70, y: 92)
                Rectangle().frame(width: 72, height: 24).position(x: 150, y: 92)
                Rectangle().frame(width: 92, height: 3).position(x: 76, y: 104)
                ForEach([22.0, 46.0, 56.0, 96.0, 124.0, 134.0, 176.0], id: \.self) { x in Circle().frame(width: 9).position(x: x, y: 107) }
                Lines { p in
                    p.move(to: CGPoint(x: 14, y: 120)); p.addLine(to: CGPoint(x: 186, y: 120))
                    p.move(to: CGPoint(x: 20, y: 116)); p.addLine(to: CGPoint(x: 14, y: 120)); p.addLine(to: CGPoint(x: 20, y: 124))
                    p.move(to: CGPoint(x: 180, y: 116)); p.addLine(to: CGPoint(x: 186, y: 120)); p.addLine(to: CGPoint(x: 180, y: 124))
                }.stroke(style: StrokeStyle(lineWidth: 1.5))
                Text("LONG").font(.system(size: 11, weight: .heavy)).padding(.horizontal, 4).background(Color.signYellow).position(x: 100, y: 120)
            }.frame(width: 200, height: 200)
        case .slowerTraffic:
            Plate(width: 132) {
                VStack(spacing: 0) {
                    ForEach(["SLOWER", "TRAFFIC", "KEEP", "RIGHT"], id: \.self) { Text($0).font(.system(size: 33, weight: .heavy).width(.condensed)) }
                }
            }
        case .flashingYellow:
            SignalHead(count: 3) { i in if i == 1 { LitLens(color: .signYellow, flashing: true) } }
        case .flashingGreen:
            SignalHead(count: 3) { i in if i == 2 { LitLens(color: .signalGreen, flashing: true) } }
        case .crossingLights:
            ZStack {
                Rectangle().fill(Color(white: 0.35)).frame(width: 8, height: 118).position(x: 100, y: 138)
                RoadSignFace(sign: .railway).frame(width: 200, height: 200).scaleEffect(0.4).position(x: 100, y: 46)
                Rectangle().fill(.black).frame(width: 116, height: 10).position(x: 100, y: 120)
                ForEach([56.0, 144.0], id: \.self) { x in
                    Circle().fill(.black).frame(width: 52).position(x: x, y: 120)
                    LitLens(color: .signRed, flashing: true).scaleEffect(0.72).position(x: x, y: 120)
                }
            }.frame(width: 200, height: 200)
        case .allWayStop:
            RoadScene {
                Crossroads()
                ForEach([(117.0, 136.0, 0.0), (83.0, 64.0, 0.0), (64.0, 117.0, 90.0), (136.0, 83.0, 90.0)], id: \.0) { s in
                    Rectangle().fill(.white).frame(width: 30, height: 4).rotationEffect(.degrees(s.2)).position(x: s.0, y: s.1)
                }
                ForEach(Array([(150.0, 150.0), (50.0, 50.0), (50.0, 150.0), (150.0, 50.0)].enumerated()), id: \.offset) { _, p in StopMark().position(x: p.0, y: p.1) }
                TopCar(color: .signBlue).position(x: 117, y: 166)
                TopCar(color: .signRed).rotationEffect(.degrees(90)).position(x: 34, y: 117)
            }
        case .blockedIntersection:
            RoadScene {
                Crossroads()
                Rectangle().fill(.white).frame(width: 30, height: 4).position(x: 117, y: 138)
                TopCar(color: Color(white: 0.85)).position(x: 117, y: 100)
                TopCar(color: .signRed).position(x: 117, y: 40)
                TopCar(color: .signBlue).position(x: 117, y: 172)
                MiniSignal(lit: 2).position(x: 154, y: 160)
            }
        case .passingCyclist:
            RoadScene {
                TwoWayRoad()
                TopCyclist().position(x: 148, y: 70)
                TopCar(color: .signBlue).rotationEffect(.degrees(-10)).position(x: 116, y: 136)
            }
        case .fireHydrant:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 150, height: 200).position(x: 75, y: 100)
                Rectangle().fill(Color(white: 0.8)).frame(width: 50, height: 200).position(x: 175, y: 100)
                Rectangle().fill(Color(white: 0.62)).frame(width: 4, height: 200).position(x: 151, y: 100)
                ForEach([-4.0, 4.0], id: \.self) { x in Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).position(x: 40 + x, y: 100) }
                TopCar(color: Color(white: 0.85)).position(x: 130, y: 26)
                TopCar(color: .signRed).position(x: 130, y: 176)
                Hydrant().position(x: 166, y: 100)
                TopCar(color: .signBlue).position(x: 92, y: 128)
            }
        case .parkedDownhill:
            RoadScene {
                Polyline([(0, 96), (200, 186), (200, 200), (0, 200)]).fill(Color.grass)
                Lines { p in p.move(to: CGPoint(x: -10, y: 82)); p.addLine(to: CGPoint(x: 210, y: 181)) }
                    .stroke(Color.road, lineWidth: 18)
                Lines { p in p.move(to: CGPoint(x: -10, y: 93)); p.addLine(to: CGPoint(x: 210, y: 192)) }
                    .stroke(Color(white: 0.75), lineWidth: 6)
                Image(systemName: "car.side.fill").font(.system(size: 76)).foregroundStyle(Color.signBlue)
                    .scaleEffect(x: -1).rotationEffect(.degrees(24.2)).position(x: 104, y: 117)
            }
        case .snowPlow:
            RoadScene {
                TwoWayRoad()
                ForEach([28.0, 172.0], id: \.self) { x in Rectangle().fill(.white).frame(width: 34, height: 200).position(x: x, y: 100) }
                ForEach(Array(SnowSpray.points.enumerated()), id: \.offset) { _, p in Circle().fill(.white).frame(width: p.2).position(x: p.0, y: p.1) }
                TopPlow().position(x: 128, y: 74)
                TopCar(color: .signBlue).position(x: 130, y: 172)
            }
        case .wheelsOffEdge:
            RoadScene {
                Rectangle().fill(Color.grass).frame(width: 196, height: 200)
                Rectangle().fill(Color(red: 0.66, green: 0.6, blue: 0.5)).frame(width: 36, height: 200).position(x: 168, y: 100)
                ForEach(0..<46) { i in
                    Circle().fill(Color(red: 0.45, green: 0.4, blue: 0.33)).frame(width: CGFloat(3 + i % 3))
                        .position(x: 152 + CGFloat((i * 37) % 32), y: CGFloat((i * 53) % 200))
                }
                Rectangle().fill(Color.road).frame(width: 120, height: 200).position(x: 90, y: 100)
                Rectangle().fill(.white).frame(width: 3, height: 200).position(x: 147, y: 100)
                Rectangle().fill(.white).frame(width: 3, height: 200).position(x: 33, y: 100)
                ForEach([-4.0, 4.0], id: \.self) { x in Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).position(x: 90 + x, y: 100) }
                TopCar(color: .signBlue).position(x: 150, y: 112)
            }
        case .truckWideTurn:
            RoadScene {
                TwoWayRoad()
                Rectangle().fill(Color.road).frame(width: 50, height: 60).position(x: 184, y: 46)
                Rectangle().fill(Color.road).frame(width: 6, height: 60).position(x: 158, y: 46)
                TopTruck(rightSignal: true).rotationEffect(.degrees(-14)).position(x: 108, y: 92)
                TopCar(color: .signBlue).position(x: 136, y: 176)
            }
        case .behindTruck:
            RoadScene {
                TwoWayRoad()
                TopTruck().position(x: 130, y: 70)
                TopCar(color: .signBlue).position(x: 130, y: 160)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 70, y: 150)
            }
        case .passStreetcar:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 184, height: 200)
                ForEach([-3.0, 3.0], id: \.self) { x in Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).position(x: 100 + x, y: 100) }
                Lines { p in
                    for x in [52.0, 148.0] { p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: 200)) }
                }.stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [14, 10]))
                Lines { p in
                    for x in [114.0, 134.0] { p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: 200)) }
                }.stroke(Color(white: 0.72), lineWidth: 3)
                Streetcar().scaleEffect(0.72).position(x: 124, y: 70)
                TopCar(color: .signBlue).position(x: 124, y: 172)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 76, y: 120)
            }
        case .motorcycleLane:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 130, height: 200)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: -61)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: 61)
                Lines { p in p.move(to: CGPoint(x: 98, y: 0)); p.addLine(to: CGPoint(x: 98, y: 200)) }
                    .stroke(.white, style: StrokeStyle(lineWidth: 4, dash: [16, 12]))
                TopMotorcycle().position(x: 131, y: 76)
                TopCar(color: .signBlue).position(x: 131, y: 166)
                TopCar(color: .signRed).position(x: 66, y: 120)
            }
        case .horseBuggy:
            RoadScene {
                TwoWayRoad()
                Buggy().position(x: 140, y: 74)
                TopCar(color: .signBlue).position(x: 128, y: 170)
            }
        case .greenLightCar:
            RoadScene {
                TwoWayRoad()
                TopCar(color: .signBlue).position(x: 130, y: 62)
                ZStack {
                    TopCar(color: Color(white: 0.85))
                    Capsule().fill(Color.signalGreen).frame(width: 16, height: 6).shadow(color: .signalGreen, radius: 5).shadow(color: .signalGreen, radius: 3).offset(y: -2)
                    ForEach(0..<6) { i in
                        Capsule().fill(Color.signalGreen).frame(width: 3, height: 7).offset(y: -15).rotationEffect(.degrees(Double(i) * 60)).offset(y: -2)
                    }
                }.position(x: 130, y: 150)
            }
        case .crossingGuard:
            RoadScene {
                TwoWayRoad()
                Rectangle().fill(.white).frame(width: 120, height: 4).position(x: 100, y: 46)
                Rectangle().fill(.white).frame(width: 120, height: 4).position(x: 100, y: 98)
                Image(systemName: "figure.walk").font(.system(size: 24, weight: .bold)).position(x: 64, y: 72)
                Image(systemName: "figure.walk").font(.system(size: 24, weight: .bold)).position(x: 84, y: 66)
                Image(systemName: "figure.stand").font(.system(size: 34, weight: .bold)).foregroundStyle(Color.signOrange).position(x: 118, y: 72)
                Rectangle().fill(Color(white: 0.3)).frame(width: 3, height: 20).position(x: 134, y: 72)
                StopMark(size: 20).position(x: 134, y: 58)
                TopCar(color: .signBlue).position(x: 130, y: 146)
            }
        case .crossingAtGreen:
            RoadScene {
                Crossroads()
                ForEach(0..<5) { i in Rectangle().fill(.white).frame(width: 8, height: 22).position(x: 74 + CGFloat(i) * 13, y: 148) }
                Image(systemName: "figure.walk").font(.system(size: 26, weight: .bold)).position(x: 110, y: 145)
                Image(systemName: "figure.walk").font(.system(size: 26, weight: .bold)).position(x: 88, y: 150)
                TopCar(color: .signBlue).position(x: 117, y: 190)
                MiniSignal(lit: 2).position(x: 154, y: 168)
            }
        case .hovLane:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 170, height: 200)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: -82)
                Rectangle().fill(.white).frame(width: 4, height: 200).offset(x: 82)
                ForEach([-29.0, -23.0], id: \.self) { x in
                    Lines { p in p.move(to: CGPoint(x: 100 + x, y: 0)); p.addLine(to: CGPoint(x: 100 + x, y: 200)) }
                        .stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [16, 12]))
                }
                Lines { p in p.move(to: CGPoint(x: 128, y: 0)); p.addLine(to: CGPoint(x: 128, y: 200)) }
                    .stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [16, 12]))
                ForEach([46.0, 156.0], id: \.self) { y in
                    Lines { p in
                        p.move(to: CGPoint(x: 46, y: y - 26)); p.addLine(to: CGPoint(x: 56, y: y))
                        p.addLine(to: CGPoint(x: 46, y: y + 26)); p.addLine(to: CGPoint(x: 36, y: y)); p.closeSubpath()
                    }.stroke(.white, lineWidth: 4)
                }
                TopCar(color: Color(white: 0.85)).position(x: 46, y: 100)
                TopCar(color: .signBlue).position(x: 100, y: 140)
                TopCar(color: .signRed).position(x: 154, y: 64)
            }
        case .nightGlare:
            RoadScene {
                TwoWayRoad()
                Rectangle().fill(Color(red: 0.02, green: 0.04, blue: 0.12).opacity(0.72)).frame(width: 200, height: 200)
                Polyline([(58, 78), (82, 78), (118, 200), (22, 200)])
                    .fill(LinearGradient(colors: [Color(red: 1, green: 0.97, blue: 0.8).opacity(0.85), .clear], startPoint: .top, endPoint: .bottom))
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 70, y: 50)
                ForEach([60.0, 80.0], id: \.self) { x in
                    Circle().fill(.white).frame(width: 9).shadow(color: .white, radius: 6).shadow(color: .yellow, radius: 10).position(x: x, y: 76)
                }
                TopCar(color: .signBlue).position(x: 130, y: 150)
            }
        case .moose:
            RoadScene {
                Rectangle().fill(Color.grass).frame(width: 200, height: 66).position(x: 100, y: 167)
                Rectangle().fill(Color.road).frame(width: 200, height: 26).position(x: 100, y: 152)
                Moose().position(x: 130, y: 100)
                Image(systemName: "car.side.fill").font(.system(size: 54)).foregroundStyle(Color.signBlue)
                    .scaleEffect(x: -1).position(x: 36, y: 132)
            }
        case .twoWayLeftTurn:
            RoadScene {
                Rectangle().fill(Color.road).frame(width: 176, height: 200)
                Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: -86)
                Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: 86)
                ForEach([71.0, 129.0], id: \.self) { x in Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).position(x: x, y: 100) }
                Lines { p in
                    for x in [77.0, 123.0] { p.move(to: CGPoint(x: x, y: 0)); p.addLine(to: CGPoint(x: x, y: 200)) }
                }.stroke(Color.signYellow, style: StrokeStyle(lineWidth: 3, dash: [14, 10]))
                Image(systemName: "arrow.turn.up.left").font(.system(size: 30, weight: .bold)).foregroundStyle(.white).position(x: 100, y: 150)
                Image(systemName: "arrow.turn.up.left").font(.system(size: 30, weight: .bold)).foregroundStyle(.white).rotationEffect(.degrees(180)).position(x: 100, y: 50)
                TopCar(color: .signBlue).position(x: 156, y: 150)
                TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 44, y: 60)
            }
        }
    }
}

// MARK: - Sign faces

private struct Plate<Content: View>: View {
    var width: CGFloat = 184
    @ViewBuilder let content: Content
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12).fill(.white).frame(width: width, height: 184)
            RoundedRectangle(cornerRadius: 9).stroke(.black, lineWidth: 3).frame(width: width - 10, height: 174)
            content
        }.frame(width: 200, height: 200)
    }
}

private struct Prohibited<Content: View>: View {
    @ViewBuilder let content: Content
    var body: some View {
        Plate {
            content
            Rectangle().fill(Color.signRed).frame(width: 140, height: 13).rotationEffect(.degrees(45))
            Circle().stroke(Color.signRed, lineWidth: 15).frame(width: 144)
        }
    }
}

private struct Diamond<Content: View>: View {
    var color: Color = .signYellow
    @ViewBuilder let content: Content
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12).fill(color).frame(width: 140, height: 140).rotationEffect(.degrees(45))
            RoundedRectangle(cornerRadius: 8).stroke(.black, lineWidth: 4).frame(width: 128, height: 128).rotationEffect(.degrees(45))
            content
        }.frame(width: 200, height: 200)
    }
}

/// A small plate under a sign, such as an advisory speed.
private struct Tab<Content: View>: View {
    var width: CGFloat = 110
    @ViewBuilder let content: Content
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 7).fill(Color.signYellow).frame(width: width, height: 50)
            RoundedRectangle(cornerRadius: 5).stroke(.black, lineWidth: 3).frame(width: width - 8, height: 42)
            content
        }
    }
}

/// A view of the road from above, on the same pale panel as the hand signals.
private struct RoadScene<Content: View>: View {
    @ViewBuilder let content: Content
    var body: some View {
        ZStack {
            Rectangle().fill(Color(red: 0.86, green: 0.91, blue: 0.95))
            content
        }
        .frame(width: 196, height: 196).clipShape(RoundedRectangle(cornerRadius: 16))
        .frame(width: 200, height: 200)
    }
}

/// A car seen from above, facing up. With lights, it has a flashing red and blue light bar.
private struct TopCar: View {
    let color: Color
    var lights = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 9).fill(color).frame(width: 30, height: 52)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.9)).frame(width: 22, height: 10).offset(y: -9)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.9)).frame(width: 22, height: 7).offset(y: 15)
            if lights { LightBar().offset(y: 2) }
        }
    }
}

private struct LightBar: View {
    var body: some View {
        HStack(spacing: 0) {
            Rectangle().fill(Color.signRed).shadow(color: .signRed, radius: 5)
            Rectangle().fill(Color(red: 0.1, green: 0.4, blue: 1)).shadow(color: .blue, radius: 5)
        }.frame(width: 26, height: 7)
    }
}

/// A two-lane road with a yellow centre line; your lane is on the right.
private struct TwoWayRoad: View {
    var body: some View {
        ZStack {
            Rectangle().fill(Color.road).frame(width: 120, height: 200)
            Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: -58)
            Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: 58)
            Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).offset(x: -3)
            Rectangle().fill(Color.signYellow).frame(width: 3, height: 200).offset(x: 3)
        }.frame(width: 200, height: 200)
    }
}

/// A two-lane road where one half of the yellow centre line is broken.
private struct CentreLineRoad: View {
    let solidOnYourSide: Bool
    var body: some View {
        ZStack {
            Rectangle().fill(Color.road).frame(width: 120, height: 200)
            Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: -58)
            Rectangle().fill(.white).frame(width: 3, height: 200).offset(x: 58)
            ForEach([-4.0, 4.0], id: \.self) { x in
                let solid = (x > 0) == solidOnYourSide
                Lines { p in p.move(to: CGPoint(x: 100 + x, y: 0)); p.addLine(to: CGPoint(x: 100 + x, y: 200)) }
                    .stroke(Color.signYellow, style: StrokeStyle(lineWidth: 4, dash: solid ? [] : [16, 12]))
            }
            TopCar(color: .signBlue).position(x: 132, y: 140)
            TopCar(color: .signRed).rotationEffect(.degrees(180)).position(x: 68, y: 52)
        }.frame(width: 200, height: 200)
    }
}

/// A bus seen from above, facing up. A school bus can show its red lights and stop arm.
private struct TopBus: View {
    var color: Color = .schoolBus
    var length: CGFloat = 96
    var flashing = false
    var leftSignal = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6).fill(color).frame(width: 38, height: length)
            RoundedRectangle(cornerRadius: 6).stroke(.black.opacity(0.45), lineWidth: 2).frame(width: 38, height: length)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.2)).frame(width: 30, height: 8).offset(y: -length / 2 + 8)
            ForEach(0..<3) { i in Rectangle().fill(.black.opacity(0.25)).frame(width: 30, height: 2).offset(y: CGFloat(i - 1) * length / 4 + 6) }
            if flashing {
                ForEach(0..<4) { i in
                    Circle().fill(Color.signRed).frame(width: 9).shadow(color: .signRed, radius: 4)
                        .offset(x: i % 2 == 0 ? -12 : 12, y: (i < 2 ? -1 : 1) * (length / 2 - 4))
                }
                ZStack {
                    Octagon().fill(.white).frame(width: 20, height: 20)
                    Octagon().fill(Color.signRed).frame(width: 16, height: 16)
                }.offset(x: -30, y: -length / 2 + 26)
            }
            if leftSignal {
                ForEach([-1.0, 1.0], id: \.self) { e in
                    Circle().fill(Color.signOrange).frame(width: 9).shadow(color: .signOrange, radius: 4)
                        .offset(x: -14, y: e * (length / 2 - 4))
                }
            }
        }
    }
}

private struct Streetcar: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10).fill(Color.signRed).frame(width: 36, height: 160)
            RoundedRectangle(cornerRadius: 4).fill(Color(white: 0.92)).frame(width: 26, height: 140)
            ForEach([-27.0, 27.0], id: \.self) { y in Rectangle().fill(Color.signRed).frame(width: 26, height: 4).offset(y: y) }
            ForEach([-50.0, 0.0, 50.0], id: \.self) { y in Rectangle().fill(.black).frame(width: 5, height: 18).offset(x: 18, y: y) }
        }
    }
}

private struct Ambulance: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 7).fill(.white).frame(width: 34, height: 62)
            RoundedRectangle(cornerRadius: 7).stroke(Color(white: 0.6), lineWidth: 1.5).frame(width: 34, height: 62)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.25)).frame(width: 26, height: 9).offset(y: -22)
            Image(systemName: "cross.fill").font(.system(size: 18)).foregroundStyle(Color.signRed).offset(y: 10)
            LightBar().offset(y: -12)
        }
    }
}

private struct Train: View {
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3) { _ in
                RoundedRectangle(cornerRadius: 4).fill(Color(white: 0.22)).frame(width: 56, height: 32)
                    .overlay(RoundedRectangle(cornerRadius: 2).fill(Color(white: 0.4)).frame(width: 44, height: 14))
            }
        }
    }
}

/// A railway gate arm, lowered across a lane from the right.
private struct GateArm: View {
    var body: some View {
        ZStack {
            HStack(spacing: 0) {
                ForEach(0..<6) { i in Rectangle().fill(i % 2 == 0 ? Color.signRed : .white).frame(width: 10, height: 7) }
            }.offset(x: -4)
            Circle().fill(Color(white: 0.15)).frame(width: 14).offset(x: 33)
        }
    }
}

/// An X painted in the lane before a pedestrian crossover.
private struct CrossMark: View {
    var body: some View {
        ZStack {
            Rectangle().fill(.white).frame(width: 6, height: 40).rotationEffect(.degrees(35))
            Rectangle().fill(.white).frame(width: 6, height: 40).rotationEffect(.degrees(-35))
        }
    }
}

private struct Cone: View {
    static let places: [(CGFloat, CGFloat)] = [(152, 124), (140, 112), (128, 100), (116, 88), (110, 72), (110, 54), (110, 36), (110, 18)]
    var body: some View {
        Circle().fill(Color.signOrange).frame(width: 13).overlay(Circle().stroke(.white, lineWidth: 2).frame(width: 7))
    }
}

/// A lit signal lens; flashing adds short rays around it.
private struct LitLens: View {
    let color: Color
    var flashing = false
    var body: some View {
        ZStack {
            Circle().fill(color).frame(width: 50).shadow(color: color, radius: 6)
            if flashing {
                ForEach(0..<8) { i in
                    Capsule().fill(color).frame(width: 4, height: 9).offset(y: -36).rotationEffect(.degrees(Double(i) * 45))
                }
            }
        }
    }
}

/// A traffic signal with dark lenses; the content draws what a lens shows.
private struct SignalHead<Lens: View>: View {
    let count: Int
    @ViewBuilder let lens: (Int) -> Lens
    var body: some View {
        VStack(spacing: 8) {
            ForEach(0..<count, id: \.self) { i in
                ZStack { Circle().fill(Color(white: 0.24)).frame(width: 50); lens(i) }
            }
        }
        .padding(11)
        .background(.black, in: RoundedRectangle(cornerRadius: 14))
        .frame(width: 200, height: 200)
    }
}

/// A flashing yellow light on a sign.
private struct Beacon: View {
    var body: some View {
        Circle().fill(Color.signYellow).frame(width: 18).padding(3).background(.black, in: Circle())
            .shadow(color: .signYellow, radius: 4)
    }
}

private enum Snow {
    /// Drifts on a stop sign as (x, y, size): enough to hide the word, with some red showing.
    static let drifts: [(CGFloat, CGFloat, CGFloat)] = [
        (40, 4, 44), (80, 0, 48), (122, 2, 46), (160, 6, 40),
        (22, 92, 44), (56, 84, 56), (98, 80, 62), (142, 84, 58), (178, 94, 44),
        (40, 112, 40), (78, 114, 50), (120, 112, 48), (160, 114, 38),
    ]
}

private enum ArrowLights {
    /// Lights that make a right-pointing arrow on a 200-point canvas.
    static let points: [(CGFloat, CGFloat)] = {
        var p: [(CGFloat, CGFloat)] = []
        for x in stride(from: 30.0, through: 132.0, by: 17) { p.append((x, 92)); p.append((x, 108)) }
        p.append((166, 100))
        for i in 1..<4 { let d = CGFloat(i) * 15; p.append((166 - d, 100 - d)); p.append((166 - d, 100 + d)) }
        return p
    }()
}

/// A school bus seen from the side, facing right.
private struct SchoolBus: View {
    var body: some View {
        ZStack {
            UnevenRoundedRectangle(topLeadingRadius: 10, bottomLeadingRadius: 4, bottomTrailingRadius: 4, topTrailingRadius: 8)
                .frame(width: 100, height: 48).position(x: 92, y: 98)
            UnevenRoundedRectangle(topLeadingRadius: 0, bottomLeadingRadius: 0, bottomTrailingRadius: 4, topTrailingRadius: 8)
                .frame(width: 22, height: 28).position(x: 151, y: 108)
            HStack(spacing: 5) {
                ForEach(0..<5) { _ in RoundedRectangle(cornerRadius: 2).fill(Color.signYellow).frame(width: 13, height: 15) }
            }.position(x: 90, y: 88)
            Rectangle().fill(Color.signYellow).frame(width: 92, height: 3).position(x: 92, y: 106)
            ForEach([66.0, 136.0], id: \.self) { x in
                Circle().fill(.black).frame(width: 24).overlay(Circle().fill(Color.signYellow).frame(width: 8)).position(x: x, y: 124)
            }
        }.frame(width: 200, height: 200)
    }
}

/// A deer leaping to the left.
private struct Deer: View {
    var body: some View {
        ZStack {
            Ellipse().frame(width: 72, height: 34).rotationEffect(.degrees(-10)).position(x: 108, y: 100)
            Lines { p in
                p.move(to: CGPoint(x: 86, y: 98)); p.addLine(to: CGPoint(x: 72, y: 72))
            }.stroke(style: StrokeStyle(lineWidth: 15, lineCap: .round))
            Ellipse().frame(width: 28, height: 15).rotationEffect(.degrees(-22)).position(x: 62, y: 68)
            Lines { p in
                // antlers
                p.move(to: CGPoint(x: 72, y: 62)); p.addLine(to: CGPoint(x: 80, y: 38)); p.addLine(to: CGPoint(x: 90, y: 30))
                p.move(to: CGPoint(x: 77, y: 48)); p.addLine(to: CGPoint(x: 90, y: 44))
                p.move(to: CGPoint(x: 67, y: 61)); p.addLine(to: CGPoint(x: 62, y: 40)); p.addLine(to: CGPoint(x: 66, y: 30))
                p.move(to: CGPoint(x: 63, y: 48)); p.addLine(to: CGPoint(x: 52, y: 44))
                // ear and tail
                p.move(to: CGPoint(x: 74, y: 64)); p.addLine(to: CGPoint(x: 84, y: 60))
                p.move(to: CGPoint(x: 142, y: 90)); p.addLine(to: CGPoint(x: 150, y: 80))
            }.stroke(style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
            Lines { p in
                // front legs reaching forward, back legs pushing off
                p.move(to: CGPoint(x: 88, y: 108)); p.addLine(to: CGPoint(x: 66, y: 116)); p.addLine(to: CGPoint(x: 50, y: 112))
                p.move(to: CGPoint(x: 94, y: 112)); p.addLine(to: CGPoint(x: 78, y: 128)); p.addLine(to: CGPoint(x: 64, y: 130))
                p.move(to: CGPoint(x: 126, y: 108)); p.addLine(to: CGPoint(x: 142, y: 126)); p.addLine(to: CGPoint(x: 158, y: 134))
                p.move(to: CGPoint(x: 134, y: 102)); p.addLine(to: CGPoint(x: 152, y: 112)); p.addLine(to: CGPoint(x: 168, y: 114))
            }.stroke(style: StrokeStyle(lineWidth: 7, lineCap: .round, lineJoin: .round))
        }.frame(width: 200, height: 200)
    }
}

/// A snowmobile seen from the side, facing right.
private struct Snowmobile: View {
    var body: some View {
        ZStack {
            Polyline([(50, 114), (58, 94), (96, 90), (108, 72), (124, 72), (120, 90), (148, 98), (156, 114)])
            Polyline([(118, 74), (130, 56), (136, 60), (127, 76)])
            RoundedRectangle(cornerRadius: 8).frame(width: 74, height: 16).position(x: 84, y: 122)
            Lines { p in
                p.move(to: CGPoint(x: 52, y: 138)); p.addLine(to: CGPoint(x: 140, y: 138))
                p.addQuadCurve(to: CGPoint(x: 160, y: 124), control: CGPoint(x: 158, y: 138))
                p.move(to: CGPoint(x: 140, y: 112)); p.addLine(to: CGPoint(x: 140, y: 138))
            }.stroke(style: StrokeStyle(lineWidth: 6, lineCap: .round, lineJoin: .round))
        }.frame(width: 200, height: 200)
    }
}

/// A fire truck seen from the side, facing left.
private struct FireTruck: View {
    var body: some View {
        ZStack {
            UnevenRoundedRectangle(topLeadingRadius: 7, bottomLeadingRadius: 2, bottomTrailingRadius: 0, topTrailingRadius: 2)
                .frame(width: 18, height: 22).position(x: 10, y: 23)
            Rectangle().frame(width: 46, height: 16).position(x: 42, y: 26)
            RoundedRectangle(cornerRadius: 2).fill(Color.signYellow).frame(width: 8, height: 7).position(x: 8, y: 19)
            Lines { p in
                for y in [6.0, 12.0] { p.move(to: CGPoint(x: 20, y: y)); p.addLine(to: CGPoint(x: 66, y: y)) }
                for x in stride(from: 24.0, through: 64.0, by: 6) { p.move(to: CGPoint(x: x, y: 6)); p.addLine(to: CGPoint(x: x, y: 12)) }
                p.move(to: CGPoint(x: 30, y: 12)); p.addLine(to: CGPoint(x: 30, y: 18))
                p.move(to: CGPoint(x: 58, y: 12)); p.addLine(to: CGPoint(x: 58, y: 18))
            }.stroke(style: StrokeStyle(lineWidth: 2))
            ForEach([12.0, 52.0], id: \.self) { x in
                Circle().frame(width: 12).overlay(Circle().fill(Color.signYellow).frame(width: 4)).position(x: x, y: 35)
            }
            Circle().fill(Color.signRed).frame(width: 7).shadow(color: .signRed, radius: 3).position(x: 9, y: 9)
        }.frame(width: 70, height: 42)
    }
}

/// Two roads crossing, seen from above, with broken centre lines.
private struct Crossroads: View {
    var body: some View {
        ZStack {
            Rectangle().fill(Color.road).frame(width: 70, height: 200)
            Rectangle().fill(Color.road).frame(width: 200, height: 70)
            Lines { p in
                for (a, b) in [((100.0, 0.0), (100.0, 60.0)), ((100.0, 140.0), (100.0, 200.0)), ((0.0, 100.0), (60.0, 100.0)), ((140.0, 100.0), (200.0, 100.0))] {
                    p.move(to: CGPoint(x: a.0, y: a.1)); p.addLine(to: CGPoint(x: b.0, y: b.1))
                }
            }.stroke(.white, style: StrokeStyle(lineWidth: 3, dash: [12, 9]))
        }.frame(width: 200, height: 200)
    }
}

/// A small stop sign for road scenes.
private struct StopMark: View {
    var size: CGFloat = 22
    var body: some View {
        ZStack {
            Octagon().fill(.white).frame(width: size, height: size)
            Octagon().fill(Color.signRed).frame(width: size * 0.8, height: size * 0.8)
        }
    }
}

/// A small traffic signal for road scenes; lit is 0 for red, 1 for yellow, 2 for green.
private struct MiniSignal: View {
    let lit: Int
    var body: some View {
        VStack(spacing: 3) {
            ForEach(0..<3, id: \.self) { i in
                let c: Color = [Color.signRed, .signYellow, .signalGreen][i]
                Circle().fill(i == lit ? c : Color(white: 0.3)).frame(width: 10).shadow(color: i == lit ? c : .clear, radius: 3)
            }
        }
        .padding(3).background(.black, in: RoundedRectangle(cornerRadius: 4))
    }
}

/// A cyclist seen from above, riding up.
private struct TopCyclist: View {
    var body: some View {
        ZStack {
            Capsule().fill(.black).frame(width: 5, height: 44)
            Rectangle().fill(.black).frame(width: 22, height: 3).offset(y: -13)
            Ellipse().fill(Color.signRed).frame(width: 24, height: 12)
            Circle().fill(Color(white: 0.2)).frame(width: 11).offset(y: -3)
        }
    }
}

private struct TopMotorcycle: View {
    var body: some View {
        ZStack {
            Capsule().fill(.black).frame(width: 10, height: 44)
            Rectangle().fill(.black).frame(width: 24, height: 3).offset(y: -13)
            Ellipse().fill(Color(white: 0.35)).frame(width: 22, height: 13).offset(y: 2)
            Circle().fill(Color.signRed).frame(width: 13).offset(y: -1)
        }
    }
}

/// A fire hydrant seen from above.
private struct Hydrant: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 2).fill(Color.signRed).frame(width: 28, height: 7)
            Circle().fill(Color.signRed).frame(width: 20)
            Circle().fill(Color(red: 0.55, green: 0.03, blue: 0.08)).frame(width: 10)
        }
    }
}

private enum SnowSpray {
    /// Snow thrown off a plow blade, as (x, y, size).
    static let points: [(CGFloat, CGFloat, CGFloat)] = [(156, 34, 10), (164, 46, 8), (152, 22, 7), (168, 30, 6), (160, 58, 6), (148, 46, 6)]
}

/// A snow plow seen from above, facing up, with flashing blue lights.
private struct TopPlow: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6).fill(Color.signOrange).frame(width: 36, height: 74)
            RoundedRectangle(cornerRadius: 6).stroke(.black.opacity(0.45), lineWidth: 2).frame(width: 36, height: 74)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.2)).frame(width: 28, height: 10).offset(y: -22)
            Rectangle().fill(Color(white: 0.55)).frame(width: 62, height: 8).rotationEffect(.degrees(-14)).offset(y: -46)
            ForEach([-12.0, 12.0], id: \.self) { x in
                Circle().fill(Color(red: 0.1, green: 0.4, blue: 1)).frame(width: 10).shadow(color: .blue, radius: 5).offset(x: x, y: -10)
            }
        }
    }
}

/// A truck with a trailer seen from above, facing up.
private struct TopTruck: View {
    var rightSignal = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 5).fill(Color(white: 0.93)).frame(width: 40, height: 88).offset(y: 14)
            RoundedRectangle(cornerRadius: 5).stroke(.black.opacity(0.45), lineWidth: 2).frame(width: 40, height: 88).offset(y: 14)
            RoundedRectangle(cornerRadius: 6).fill(Color.signRed).frame(width: 34, height: 26).offset(y: -44)
            RoundedRectangle(cornerRadius: 3).fill(Color(white: 0.2)).frame(width: 26, height: 7).offset(y: -50)
            ForEach([-21.0, 21.0], id: \.self) { x in Rectangle().fill(.black).frame(width: 6, height: 4).offset(x: x, y: -42) }
            if rightSignal {
                ForEach([-54.0, 55.0], id: \.self) { y in
                    Circle().fill(Color.signOrange).frame(width: 9).shadow(color: .signOrange, radius: 4).offset(x: 15, y: y)
                }
            }
        }
    }
}

/// A horse pulling a buggy, seen from above, with a slow-moving vehicle sign on the back.
private struct Buggy: View {
    var body: some View {
        ZStack {
            let brown = Color(red: 0.45, green: 0.3, blue: 0.18)
            ForEach([-8.0, 8.0], id: \.self) { x in Rectangle().fill(brown).frame(width: 2, height: 22).offset(x: x, y: -18) }
            Ellipse().fill(brown).frame(width: 14, height: 34).offset(y: -38)
            Ellipse().fill(brown).frame(width: 9, height: 16).offset(y: -60)
            RoundedRectangle(cornerRadius: 4).fill(.black).frame(width: 30, height: 42).offset(y: 10)
            ZStack {
                Triangle().fill(Color.signRed).frame(width: 18, height: 15)
                Triangle().fill(Color.signOrange).frame(width: 10, height: 8).offset(y: 2.5)
            }.offset(y: 38)
        }
    }
}

/// A moose standing, seen from the side, facing left.
private struct Moose: View {
    var body: some View {
        ZStack {
            Ellipse().frame(width: 66, height: 34).position(x: 72, y: 50)
            Ellipse().frame(width: 32, height: 22).position(x: 56, y: 38)
            Lines { p in p.move(to: CGPoint(x: 52, y: 44)); p.addLine(to: CGPoint(x: 36, y: 54)) }
                .stroke(style: StrokeStyle(lineWidth: 18, lineCap: .round))
            Ellipse().frame(width: 34, height: 16).rotationEffect(.degrees(-32)).position(x: 26, y: 62)
            // flat antlers spreading out from the top of the head
            Ellipse().frame(width: 28, height: 11).rotationEffect(.degrees(22)).position(x: 22, y: 38)
            Ellipse().frame(width: 28, height: 11).rotationEffect(.degrees(-22)).position(x: 52, y: 38)
            Lines { p in
                p.move(to: CGPoint(x: 36, y: 50)); p.addLine(to: CGPoint(x: 30, y: 42))
                p.move(to: CGPoint(x: 38, y: 50)); p.addLine(to: CGPoint(x: 44, y: 42))
                p.move(to: CGPoint(x: 34, y: 66)); p.addLine(to: CGPoint(x: 35, y: 78))
                p.move(to: CGPoint(x: 104, y: 44)); p.addLine(to: CGPoint(x: 110, y: 50))
            }.stroke(style: StrokeStyle(lineWidth: 5, lineCap: .round))
            Lines { p in
                for (a, b) in [((52.0, 60.0), (48.0, 102.0)), ((62.0, 62.0), (64.0, 102.0)), ((88.0, 62.0), (86.0, 102.0)), ((98.0, 58.0), (100.0, 102.0))] {
                    p.move(to: CGPoint(x: a.0, y: a.1)); p.addLine(to: CGPoint(x: b.0, y: b.1))
                }
            }.stroke(style: StrokeStyle(lineWidth: 7, lineCap: .round))
        }
        .foregroundStyle(Color(red: 0.33, green: 0.22, blue: 0.14))
        .frame(width: 120, height: 110)
    }
}

// MARK: - Shapes

private struct Lines: Shape {
    let draw: (inout Path) -> Void
    init(_ draw: @escaping (inout Path) -> Void) { self.draw = draw }
    func path(in rect: CGRect) -> Path { var p = Path(); draw(&p); return p }
}

private struct Polygon {
    static func path(_ points: [(CGFloat, CGFloat)], in r: CGRect) -> Path {
        var p = Path()
        p.addLines(points.map { CGPoint(x: r.minX + $0.0 * r.width, y: r.minY + $0.1 * r.height) })
        p.closeSubpath()
        return p
    }
}

private struct Octagon: Shape {
    func path(in r: CGRect) -> Path {
        let a: CGFloat = 0.293, b = 1 - a
        return Polygon.path([(a, 0), (b, 0), (1, a), (1, b), (b, 1), (a, 1), (0, b), (0, a)], in: r)
    }
}

private struct Triangle: Shape {
    func path(in r: CGRect) -> Path { Polygon.path([(0.5, 0), (1, 1), (0, 1)], in: r) }
}

private struct Pentagon: Shape {
    func path(in r: CGRect) -> Path { Polygon.path([(0.5, 0), (1, 0.42), (1, 1), (0, 1), (0, 0.42)], in: r) }
}

private struct UpArrow: Shape {
    func path(in r: CGRect) -> Path {
        let h = r.width * 0.85 / r.height
        return Polygon.path([(0.5, 0), (1, h), (0.66, h), (0.66, 1), (0.34, 1), (0.34, h), (0, h)], in: r)
    }
}

private struct ArrowRight: Shape {
    func path(in r: CGRect) -> Path {
        let x = 1 - r.height * 0.7 / r.width
        return Polygon.path([(0, 0.25), (x, 0.25), (x, 0), (1, 0.5), (x, 1), (x, 0.75), (0, 0.75)], in: r)
    }
}

private struct TurnArrow: View {
    var body: some View {
        ZStack {
            Lines { p in
                p.move(to: CGPoint(x: 74, y: 144)); p.addLine(to: CGPoint(x: 74, y: 86)); p.addLine(to: CGPoint(x: 118, y: 86))
            }.stroke(style: StrokeStyle(lineWidth: 17))
            Triangle().frame(width: 46, height: 32).rotationEffect(.degrees(90)).position(x: 130, y: 86)
        }.frame(width: 200, height: 200)
    }
}

private struct Polyline: Shape {
    let points: [(CGFloat, CGFloat)]
    init(_ points: [(CGFloat, CGFloat)]) { self.points = points }
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.addLines(points.map { CGPoint(x: $0.0, y: $0.1) })
        p.closeSubpath()
        return p
    }
}

/// Drawn as "divided road begins"; rotate it 180 degrees for "divided road ends".
private struct DividedRoad: View {
    var body: some View {
        ZStack {
            UnevenRoundedRectangle(topLeadingRadius: 3, bottomLeadingRadius: 10, bottomTrailingRadius: 10, topTrailingRadius: 3)
                .frame(width: 20, height: 40).position(x: 100, y: 62)
            Lines { p in
                p.move(to: CGPoint(x: 114, y: 150))
                p.addCurve(to: CGPoint(x: 134, y: 86), control1: CGPoint(x: 114, y: 116), control2: CGPoint(x: 134, y: 118))
                p.move(to: CGPoint(x: 66, y: 74))
                p.addCurve(to: CGPoint(x: 86, y: 132), control1: CGPoint(x: 66, y: 108), control2: CGPoint(x: 86, y: 104))
            }.stroke(style: StrokeStyle(lineWidth: 11))
            Triangle().frame(width: 28, height: 22).position(x: 134, y: 78)
            Triangle().rotation(.degrees(180)).frame(width: 28, height: 22).position(x: 86, y: 140)
        }.frame(width: 200, height: 200)
    }
}

private struct HandSignal: View {
    let end: CGPoint
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.86, green: 0.91, blue: 0.95)).frame(width: 196, height: 176)
            Image(systemName: "car.rear.fill").font(.system(size: 112)).foregroundStyle(Color.signBlue).offset(x: 26, y: 6)
            Lines { p in
                p.move(to: CGPoint(x: 78, y: 96)); p.addLine(to: CGPoint(x: 34, y: 96)); p.addLine(to: end)
            }.stroke(style: StrokeStyle(lineWidth: 14, lineCap: .round, lineJoin: .round))
        }.frame(width: 200, height: 200)
    }
}

private struct UTurnArrow: View {
    var body: some View {
        ZStack {
            Lines { p in
                p.move(to: CGPoint(x: 126, y: 142)); p.addLine(to: CGPoint(x: 126, y: 88))
                p.addArc(center: CGPoint(x: 100, y: 88), radius: 26, startAngle: .zero, endAngle: .degrees(180), clockwise: true)
                p.addLine(to: CGPoint(x: 74, y: 112))
            }.stroke(style: StrokeStyle(lineWidth: 16))
            Triangle().rotation(.degrees(180)).frame(width: 44, height: 32).position(x: 74, y: 124)
        }.frame(width: 200, height: 200)
    }
}

private struct CenterTurn: View {
    var body: some View {
        ZStack {
            Lines { p in
                p.move(to: CGPoint(x: 118, y: 168)); p.addLine(to: CGPoint(x: 118, y: 142))
                p.addQuadCurve(to: CGPoint(x: 82, y: 116), control: CGPoint(x: 118, y: 116))
            }.stroke(style: StrokeStyle(lineWidth: 12))
            Triangle().frame(width: 32, height: 24).rotationEffect(.degrees(-90)).position(x: 72, y: 116)
        }.frame(width: 200, height: 200)
    }
}

private struct Digger: View {
    var body: some View {
        ZStack {
            Circle().frame(width: 20).position(x: 94, y: 56)
            Lines { p in
                p.move(to: CGPoint(x: 90, y: 74)); p.addLine(to: CGPoint(x: 78, y: 108))
            }.stroke(style: StrokeStyle(lineWidth: 18, lineCap: .round))
            Lines { p in
                p.move(to: CGPoint(x: 78, y: 110)); p.addLine(to: CGPoint(x: 94, y: 126)); p.addLine(to: CGPoint(x: 90, y: 148))
                p.move(to: CGPoint(x: 76, y: 110)); p.addLine(to: CGPoint(x: 64, y: 146))
                p.move(to: CGPoint(x: 92, y: 78)); p.addLine(to: CGPoint(x: 112, y: 98))
            }.stroke(style: StrokeStyle(lineWidth: 10, lineCap: .round, lineJoin: .round))
            Lines { p in
                p.move(to: CGPoint(x: 86, y: 90)); p.addLine(to: CGPoint(x: 134, y: 124))
            }.stroke(style: StrokeStyle(lineWidth: 5, lineCap: .round))
            Ellipse().trim(from: 0.5, to: 1).frame(width: 48, height: 44).position(x: 136, y: 148)
        }.frame(width: 200, height: 200)
    }
}

private extension Shape {
    /// Softens the corners of a filled shape by stroking it with round joins.
    func rounded(_ radius: CGFloat, _ color: Color) -> some View {
        fill(color).overlay(stroke(color, style: StrokeStyle(lineWidth: radius, lineJoin: .round)))
    }
}

extension Color {
    static let signRed = Color(red: 0.80, green: 0.07, blue: 0.13)
    static let signYellow = Color(red: 1.0, green: 0.80, blue: 0.0)
    static let signOrange = Color(red: 1.0, green: 0.51, blue: 0.07)
    static let signGreen = Color(red: 0.0, green: 0.52, blue: 0.29)
    static let signBlue = Color(red: 0.0, green: 0.30, blue: 0.60)
    static let signLime = Color(red: 0.80, green: 0.92, blue: 0.13)
    static let road = Color(white: 0.45)
    static let grass = Color(red: 0.42, green: 0.68, blue: 0.36)
    static let schoolBus = Color(red: 0.98, green: 0.71, blue: 0.0)
    static let signalGreen = Color(red: 0.15, green: 0.8, blue: 0.45)
}
