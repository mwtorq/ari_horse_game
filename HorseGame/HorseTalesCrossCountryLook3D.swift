import SceneKit
import UIKit

/// Soft HT cross-country accents — log piles, brush fences, water complex, start box, flags.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCrossCountryLook3D {

    static func applyAll(on root: SCNNode) {
        addLogPiles(on: root)
        addBrushFences(on: root)
        addWaterComplex(on: root)
        addStartBox(on: root)
        addCourseFlags(on: root)
        addOptOutRails(on: root)
        addTimingBooth(on: root)
        addWarmupRails(on: root)
        polishCrossCountryMaterials(on: root)
    }

    // MARK: - Log piles

    /// Soft stacked log jumps near forest trail edge.
    private static func addLogPiles(on root: SCNNode) {
        if root.childNode(withName: "htXCLogs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCLogs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let pile = GeometryKit3D.xcLogPile(count: 2 + (i % 2))
            pile.position = SCNVector3(p.x - 8.0 + Float(i) * 4.5, 0, p.z + Float(i % 2) * 3.0 - 4.0)
            pile.eulerAngles.y = Float(i) * 0.3
            group.addChildNode(pile)
        }
        root.addChildNode(group)
    }

    // MARK: - Brush fences

    /// Soft brush / hedge fences.
    private static func addBrushFences(on root: SCNNode) {
        if root.childNode(withName: "htXCBrush", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCBrush"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let brush = GeometryKit3D.xcBrushFence()
            brush.position = SCNVector3(p.x + Float(i) * 5.0 - 5.0, 0, p.z - 6.0)
            group.addChildNode(brush)
        }
        root.addChildNode(group)
    }

    // MARK: - Water complex

    /// Soft XC water complex — wet sand rim + shallow pool cue.
    private static func addWaterComplex(on root: SCNNode) {
        if root.childNode(withName: "htXCWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCWater"
        let p = WorldCoords3D.place(.wildMeadow)
        let complex = GeometryKit3D.xcWaterComplex()
        complex.position = SCNVector3(p.x + 8.0, 0, p.z + 4.0)
        group.addChildNode(complex)
        root.addChildNode(group)
    }

    // MARK: - Start box

    /// Soft XC start box rails.
    private static func addStartBox(on root: SCNNode) {
        if root.childNode(withName: "htXCStart", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCStart"
        let p = WorldCoords3D.place(.jumpArena)
        let box = GeometryKit3D.xcStartBox()
        box.position = SCNVector3(p.x - 10.0, 0, p.z + 8.0)
        group.addChildNode(box)
        root.addChildNode(group)
    }

    // MARK: - Course flags

    /// Soft red/white course flags.
    private static func addCourseFlags(on root: SCNNode) {
        if root.childNode(withName: "htXCFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCFlags"
        let hubs: [WorldPlace] = [.forest, .wildMeadow, .jumpArena]
        for (hi, place) in hubs.enumerated() {
            let p = WorldCoords3D.place(place)
            for side in 0..<2 {
                let flag = GeometryKit3D.xcCourseFlag(red: side == 0)
                flag.position = SCNVector3(p.x + Float(side) * 4.0 - 2.0, 0, p.z + Float(hi) * 0.5)
                group.addChildNode(flag)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Opt-out rails

    /// Soft optional long-route rails.
    private static func addOptOutRails(on root: SCNNode) {
        if root.childNode(withName: "htXCOptOut", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCOptOut"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let rail = GeometryKit3D.splitRailBay(width: 2.2)
            rail.position = SCNVector3(p.x + 6.0, 0, p.z - 2.0 + Float(i) * 2.4)
            group.addChildNode(rail)
        }
        root.addChildNode(group)
    }

    // MARK: - Timing booth

    /// Soft XC timing booth.
    private static func addTimingBooth(on root: SCNNode) {
        if root.childNode(withName: "htXCTiming", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCTiming"
        let p = WorldCoords3D.place(.jumpArena)
        let booth = GeometryKit3D.judgesBooth()
        booth.position = SCNVector3(p.x - 12.0, 0, p.z + 6.0)
        group.addChildNode(booth)
        root.addChildNode(group)
    }

    // MARK: - Warmup

    /// Soft XC warmup rails.
    private static func addWarmupRails(on root: SCNNode) {
        if root.childNode(withName: "htXCWarmup", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htXCWarmup"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<4 {
            let bay = GeometryKit3D.splitRailBay(width: 2.0)
            bay.position = SCNVector3(p.x - 14.0 + Float(i) * 2.2, 0, p.z + 10.0)
            group.addChildNode(bay)
        }
        let oxer = GeometryKit3D.jumpOxer()
        oxer.position = SCNVector3(p.x - 10.0, 0, p.z + 12.0)
        group.addChildNode(oxer)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft bark + dry brush — no harsh black XC outlines.
    private static func polishCrossCountryMaterials(on root: SCNNode) {
        let names = [
            "htXCLogs", "htXCBrush", "htXCWater", "htXCStart",
            "htXCFlags", "htXCOptOut", "htXCTiming", "htXCWarmup",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("log") || n.contains("bark") || n.contains("brush") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("flag") || n.contains("fabric") {
                        mat.roughness.contents = NSNumber(value: 0.8)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
