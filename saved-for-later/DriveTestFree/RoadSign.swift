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
}
