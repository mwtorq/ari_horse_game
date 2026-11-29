import SceneKit
import UIKit

/// Soft HT SoftHedgehogMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHedgehogMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHeeBlooms(on: root)
        addHeeStems(on: root)
        addHeeLeaves(on: root)
        addHeeBees(on: root)
        addHeeDew(on: root)
        addHeeGrass(on: root)
        addHeeButterfly(on: root)
        addHeeStone(on: root)
        addHeeSoil(on: root)
        addHeeCloth(on: root)
        addHeeBase(on: root)
        addHeeShadow(on: root)
        polishSoftHedgehogMushroomCrestMaterials(on: root)
    }

    private static func addHeeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHeeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHedgehogMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeeStems(on root: SCNNode) {
        if root.childNode(withName: "htHeeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHedgehogMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHeeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHedgehogMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHeeBees(on root: SCNNode) {
        if root.childNode(withName: "htHeeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHedgehogMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeeDew(on root: SCNNode) {
        if root.childNode(withName: "htHeeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHedgehogMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHeeGrass(on root: SCNNode) {
        if root.childNode(withName: "htHeeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHedgehogMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHeeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHeeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHedgehogMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeeStone(on root: SCNNode) {
        if root.childNode(withName: "htHeeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHedgehogMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeeSoil(on root: SCNNode) {
        if root.childNode(withName: "htHeeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgehogMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeeCloth(on root: SCNNode) {
        if root.childNode(withName: "htHeeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgehogMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeeBase(on root: SCNNode) {
        if root.childNode(withName: "htHeeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgehogMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeeShadow(on root: SCNNode) {
        if root.childNode(withName: "htHeeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHedgehogMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHedgehogMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
