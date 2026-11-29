import SceneKit
import UIKit

/// Soft HT ButterflyBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButterflyBushLook3D {

    static func applyAll(on root: SCNNode) {
        addBushBody(on: root)
        addBushBlooms(on: root)
        addBushFlies(on: root)
        addBushStem(on: root)
        addBushLeaves(on: root)
        addBushBees(on: root)
        addBushPot(on: root)
        addBushSoil(on: root)
        addBushDew(on: root)
        addBushCloth(on: root)
        addBushBase(on: root)
        addBushShadow(on: root)
        polishButterflyBushMaterials(on: root)
    }

    private static func addBushBody(on root: SCNNode) {
        if root.childNode(withName: "htBushBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushBody"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.butterflyBushBody()
        b.position = SCNVector3(p.x + 1.2, 0.55, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBushBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBushBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.butterflyBushBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.5 + Float(i / 4) * 0.2, p.z - 0.3 - Float(i % 2) * 0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addBushFlies(on root: SCNNode) {
        if root.childNode(withName: "htBushFlies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushFlies"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let f = GeometryKit3D.butterflyBushButterfly(index: i)
            f.position = SCNVector3(p.x + 1.1 + Float(i) * 0.15, 0.85 + Float(i) * 0.05, p.z - 0.35)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBushStem(on root: SCNNode) {
        if root.childNode(withName: "htBushStem", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushStem"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.butterflyBushStem()
        s.position = SCNVector3(p.x + 1.2, 0.25, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBushLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBushLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.butterflyBushLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.4, p.z - 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addBushBees(on root: SCNNode) {
        if root.childNode(withName: "htBushBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.butterflyBushBee(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.15, 0.7, p.z - 0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addBushPot(on root: SCNNode) {
        if root.childNode(withName: "htBushPot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushPot"
        let p = WorldCoords3D.place(.frankGarden)
        let pot = GeometryKit3D.butterflyBushPot()
        pot.position = SCNVector3(p.x + 1.2, 0.15, p.z - 0.4)
        group.addChildNode(pot)
        root.addChildNode(group)
    }

    private static func addBushSoil(on root: SCNNode) {
        if root.childNode(withName: "htBushSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.butterflyBushSoil()
        s.position = SCNVector3(p.x + 1.2, 0.28, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBushDew(on root: SCNNode) {
        if root.childNode(withName: "htBushDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let d = GeometryKit3D.butterflyBushDew(index: i)
            d.position = SCNVector3(p.x + 1.1 + Float(i) * 0.08, 0.65, p.z - 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addBushCloth(on root: SCNNode) {
        if root.childNode(withName: "htBushCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.butterflyBushCloth()
        c.position = SCNVector3(p.x + 1.2, 0.04, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addBushBase(on root: SCNNode) {
        if root.childNode(withName: "htBushBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.butterflyBushBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBushShadow(on root: SCNNode) {
        if root.childNode(withName: "htBushShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBushShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.butterflyBushShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishButterflyBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
