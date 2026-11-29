import SceneKit
import UIKit

/// Soft HT sundial accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSundialLook3D {

    static func applyAll(on root: SCNNode) {
        addDial(on: root)
        addGnomon(on: root)
        addPlinth(on: root)
        addHourMarks(on: root)
        addCompassRose(on: root)
        addBench(on: root)
        addShadowCard(on: root)
        addPlaque(on: root)
        addRing(on: root)
        addPath(on: root)
        addPlanter(on: root)
        addBird(on: root)
        polishSundialMaterials(on: root)
    }

    private static func addDial(on root: SCNNode) {
        if root.childNode(withName: "htSundial", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSundial"
        let p = WorldCoords3D.place(.lawn)
        let dial = GeometryKit3D.gardenSundial()
        dial.position = SCNVector3(p.x + 2.5, 0, p.z + 4.0)
        group.addChildNode(dial)
        root.addChildNode(group)
    }

    private static func addGnomon(on root: SCNNode) {
        if root.childNode(withName: "htGnomon", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGnomon"
        let p = WorldCoords3D.place(.lawn)
        let g = GeometryKit3D.sundialGnomon()
        g.position = SCNVector3(p.x + 2.5, 0.55, p.z + 4.0)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addPlinth(on root: SCNNode) {
        if root.childNode(withName: "htDialPlinth", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialPlinth"
        let p = WorldCoords3D.place(.lawn)
        let plinth = GeometryKit3D.sundialPlinth()
        plinth.position = SCNVector3(p.x + 2.5, 0, p.z + 4.0)
        group.addChildNode(plinth)
        root.addChildNode(group)
    }

    private static func addHourMarks(on root: SCNNode) {
        if root.childNode(withName: "htHourMarks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHourMarks"
        let p = WorldCoords3D.place(.lawn)
        let marks = GeometryKit3D.sundialHourMarks()
        marks.position = SCNVector3(p.x + 2.5, 0.52, p.z + 4.0)
        group.addChildNode(marks)
        root.addChildNode(group)
    }

    private static func addCompassRose(on root: SCNNode) {
        if root.childNode(withName: "htCompassRose", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompassRose"
        let p = WorldCoords3D.place(.lawn)
        let rose = GeometryKit3D.sundialCompassRose()
        rose.position = SCNVector3(p.x + 2.5, 0.02, p.z + 4.0)
        group.addChildNode(rose)
        root.addChildNode(group)
    }

    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htDialBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialBench"
        let p = WorldCoords3D.place(.lawn)
        let bench = GeometryKit3D.sundialGardenBench()
        bench.position = SCNVector3(p.x + 3.5, 0, p.z + 4.5)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    private static func addShadowCard(on root: SCNNode) {
        if root.childNode(withName: "htDialShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.sundialSoftShadow()
        sh.position = SCNVector3(p.x + 2.7, 0.03, p.z + 4.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func addPlaque(on root: SCNNode) {
        if root.childNode(withName: "htDialPlaque", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialPlaque"
        let p = WorldCoords3D.place(.lawn)
        let pl = GeometryKit3D.sundialPlaque()
        pl.position = SCNVector3(p.x + 2.5, 0.25, p.z + 4.35)
        group.addChildNode(pl)
        root.addChildNode(group)
    }

    private static func addRing(on root: SCNNode) {
        if root.childNode(withName: "htDialRing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialRing"
        let p = WorldCoords3D.place(.lawn)
        let ring = GeometryKit3D.sundialStoneRing()
        ring.position = SCNVector3(p.x + 2.5, 0.02, p.z + 4.0)
        group.addChildNode(ring)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htDialPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialPath"
        let p = WorldCoords3D.place(.lawn)
        let path = GeometryKit3D.sundialApproachPath()
        path.position = SCNVector3(p.x + 2.5, 0.02, p.z + 3.2)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addPlanter(on root: SCNNode) {
        if root.childNode(withName: "htDialPlanter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialPlanter"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let pl = GeometryKit3D.sundialEdgePlanter(index: i)
            pl.position = SCNVector3(p.x + 1.5 + Float(i) * 2.0, 0, p.z + 4.5)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addBird(on root: SCNNode) {
        if root.childNode(withName: "htDialBird", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDialBird"
        let p = WorldCoords3D.place(.lawn)
        let bird = GeometryKit3D.sundialAccentBird()
        bird.position = SCNVector3(p.x + 2.8, 0.7, p.z + 3.8)
        group.addChildNode(bird)
        root.addChildNode(group)
    }

    private static func polishSundialMaterials(on root: SCNNode) {
        let names = [
            "htSundial", "htGnomon", "htDialPlinth", "htHourMarks",
            "htCompassRose", "htDialBench", "htDialShadow", "htDialPlaque",
            "htDialRing", "htDialPath", "htDialPlanter", "htDialBird",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
