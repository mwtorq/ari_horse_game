import SceneKit
import UIKit

/// Soft HT pottingshed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPottingShedLook3D {

    static func applyAll(on root: SCNNode) {
        addShed(on: root)
        addBench(on: root)
        addPots(on: root)
        addSoilBag(on: root)
        addSeedFlats(on: root)
        addHose(on: root)
        addShelf(on: root)
        addWindow(on: root)
        addWaterCan(on: root)
        addTrowel(on: root)
        addLabels(on: root)
        addMat(on: root)
        polishPottingShedMaterials(on: root)
    }

    private static func addShed(on root: SCNNode) {
        if root.childNode(withName: "htPottingShed", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPottingShed"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.pottingShedShell()
        s.position = SCNVector3(p.x - 6.0, 0, p.z - 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htPottingBench2", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPottingBench2"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.pottingBench()
        b.position = SCNVector3(p.x - 5.5, 0, p.z - 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPots(on root: SCNNode) {
        if root.childNode(withName: "htClayPots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htClayPots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let pot = GeometryKit3D.pottingClayPot(index: i)
            pot.position = SCNVector3(p.x - 6.5 + Float(i) * 0.4, 0, p.z - 2.0)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addSoilBag(on root: SCNNode) {
        if root.childNode(withName: "htSoilBag", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSoilBag"
        let p = WorldCoords3D.place(.frankGarden)
        let bag = GeometryKit3D.pottingSoilBag()
        bag.position = SCNVector3(p.x - 5.0, 0, p.z - 3.5)
        group.addChildNode(bag)
        root.addChildNode(group)
    }

    private static func addSeedFlats(on root: SCNNode) {
        if root.childNode(withName: "htSeedFlats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSeedFlats"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let flat = GeometryKit3D.seedFlatTray(index: i)
            flat.position = SCNVector3(p.x - 5.8 + Float(i) * 0.45, 0.9, p.z - 2.5)
            group.addChildNode(flat)
        }
        root.addChildNode(group)
    }

    private static func addHose(on root: SCNNode) {
        if root.childNode(withName: "htShedHose", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedHose"
        let p = WorldCoords3D.place(.frankGarden)
        let h = GeometryKit3D.pumpHoseReel()
        h.position = SCNVector3(p.x - 4.5, 0, p.z - 3.0)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addShelf(on root: SCNNode) {
        if root.childNode(withName: "htShedShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedShelf"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.pottingToolShelf()
        sh.position = SCNVector3(p.x - 6.5, 1.2, p.z - 3.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func addWindow(on root: SCNNode) {
        if root.childNode(withName: "htShedWindow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedWindow"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.pottingShedWindow()
        w.position = SCNVector3(p.x - 6.0, 1.5, p.z - 2.4)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWaterCan(on root: SCNNode) {
        if root.childNode(withName: "htShedCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedCan"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.flowerWateringCan(index: 0)
        c.position = SCNVector3(p.x - 4.8, 0, p.z - 2.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTrowel(on root: SCNNode) {
        if root.childNode(withName: "htShedTrowel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedTrowel"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.pottingTrowel()
        t.position = SCNVector3(p.x - 5.3, 0.9, p.z - 2.3)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addLabels(on root: SCNNode) {
        if root.childNode(withName: "htShedLabels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedLabels"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.pottingLabelStakes()
        l.position = SCNVector3(p.x - 5.6, 0.9, p.z - 2.7)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htShedMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShedMat"
        let p = WorldCoords3D.place(.frankGarden)
        let m = GeometryKit3D.pottingFloorMat()
        m.position = SCNVector3(p.x - 5.5, 0.02, p.z - 2.8)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func polishPottingShedMaterials(on root: SCNNode) {
        let names = [
            "htPottingShed", "htPottingBench2", "htClayPots", "htSoilBag",
            "htSeedFlats", "htShedHose", "htShedShelf", "htShedWindow",
            "htShedCan", "htShedTrowel", "htShedLabels", "htShedMat",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
