import SceneKit
import UIKit

/// Soft HT compost accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCompostLook3D {

    static func applyAll(on root: SCNNode) {
        addBin(on: root)
        addPile(on: root)
        addFork(on: root)
        addWheelbarrow(on: root)
        addLeafBags(on: root)
        addThermometer(on: root)
        addScreen(on: root)
        addWormBin(on: root)
        addMulch(on: root)
        addLid(on: root)
        addGloves(on: root)
        addBucket(on: root)
        polishCompostMaterials(on: root)


    }
    private static func addBin(on root: SCNNode) {
        if root.childNode(withName: "htCompostBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostBin"
        let p = WorldCoords3D.place(.frankGarden)
        let bin = GeometryKit3D.compostBin()
        bin.position = SCNVector3(p.x + 6.0, 0, p.z - 2.0)
        group.addChildNode(bin)
        root.addChildNode(group)


    }
    private static func addPile(on root: SCNNode) {
        if root.childNode(withName: "htCompostPile", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostPile"
        let p = WorldCoords3D.place(.frankGarden)
        let pile = GeometryKit3D.compostPile()
        pile.position = SCNVector3(p.x + 7.2, 0, p.z - 2.0)
        group.addChildNode(pile)
        root.addChildNode(group)


    }
    private static func addFork(on root: SCNNode) {
        if root.childNode(withName: "htCompostFork", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostFork"
        let p = WorldCoords3D.place(.frankGarden)
        let fork = GeometryKit3D.compostPitchfork()
        fork.position = SCNVector3(p.x + 5.5, 0, p.z - 1.5)
        fork.eulerAngles.z = -0.3
        group.addChildNode(fork)
        root.addChildNode(group)


    }
    private static func addWheelbarrow(on root: SCNNode) {
        if root.childNode(withName: "htCompostBarrow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostBarrow"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.ranchWheelbarrow()
        w.position = SCNVector3(p.x + 5.0, 0, p.z - 2.5)
        group.addChildNode(w)
        root.addChildNode(group)


    }
    private static func addLeafBags(on root: SCNNode) {
        if root.childNode(withName: "htLeafBags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLeafBags"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let bag = GeometryKit3D.compostLeafBag(index: i)
            bag.position = SCNVector3(p.x + 6.5 + Float(i) * 0.45, 0, p.z - 3.0)
            group.addChildNode(bag)
        }
        root.addChildNode(group)


    }
    private static func addThermometer(on root: SCNNode) {
        if root.childNode(withName: "htCompostThermo", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostThermo"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.compostThermometer()
        t.position = SCNVector3(p.x + 6.2, 0.8, p.z - 2.0)
        group.addChildNode(t)
        root.addChildNode(group)


    }
    private static func addScreen(on root: SCNNode) {
        if root.childNode(withName: "htCompostScreen", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostScreen"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.compostSiftingScreen()
        s.position = SCNVector3(p.x + 7.5, 0, p.z - 1.2)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addWormBin(on root: SCNNode) {
        if root.childNode(withName: "htWormBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWormBin"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.compostWormBin()
        w.position = SCNVector3(p.x + 5.2, 0, p.z - 1.2)
        group.addChildNode(w)
        root.addChildNode(group)


    }
    private static func addMulch(on root: SCNNode) {
        if root.childNode(withName: "htMulchHeap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMulchHeap"
        let p = WorldCoords3D.place(.frankGarden)
        let m = GeometryKit3D.compostMulchHeap()
        m.position = SCNVector3(p.x + 7.8, 0, p.z - 2.8)
        group.addChildNode(m)
        root.addChildNode(group)


    }
    private static func addLid(on root: SCNNode) {
        if root.childNode(withName: "htCompostLid", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostLid"
        let p = WorldCoords3D.place(.frankGarden)
        let lid = GeometryKit3D.compostBinLid()
        lid.position = SCNVector3(p.x + 6.0, 1.1, p.z - 2.0)
        group.addChildNode(lid)
        root.addChildNode(group)


    }
    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htCompostGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostGloves"
        let p = WorldCoords3D.place(.frankGarden)
        let g = GeometryKit3D.compostWorkGloves()
        g.position = SCNVector3(p.x + 5.6, 0.9, p.z - 2.2)
        group.addChildNode(g)
        root.addChildNode(group)


    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htCompostBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCompostBucket"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.ranchBucket(color: UIColor(red: 0.4, green: 0.45, blue: 0.35, alpha: 1))
        b.position = SCNVector3(p.x + 5.8, 0, p.z - 3.2)
        group.addChildNode(b)
        root.addChildNode(group)


    }
    private static func polishCompostMaterials(on root: SCNNode) {
        let names = [
            "htCompostBin", "htCompostPile", "htCompostFork", "htCompostBarrow",
            "htLeafBags", "htCompostThermo", "htCompostScreen", "htWormBin",
            "htMulchHeap", "htCompostLid", "htCompostGloves", "htCompostBucket",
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
