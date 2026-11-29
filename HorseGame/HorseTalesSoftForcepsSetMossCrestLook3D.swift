import SceneKit
import UIKit

/// Soft HT SoftForcepsSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForcepsSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJQBlooms(on: root)
        addCJQStems(on: root)
        addCJQLeaves(on: root)
        addCJQBees(on: root)
        addCJQDew(on: root)
        addCJQGrass(on: root)
        addCJQButterfly(on: root)
        addCJQStone(on: root)
        addCJQSoil(on: root)
        addCJQCloth(on: root)
        addCJQBase(on: root)
        addCJQShadow(on: root)
        polishSoftForcepsSetMossCrestMaterials(on: root)
    }

    private static func addCJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softForcepsSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJQStems(on root: SCNNode) {
        if root.childNode(withName: "htCJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softForcepsSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softForcepsSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJQBees(on root: SCNNode) {
        if root.childNode(withName: "htCJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softForcepsSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJQDew(on root: SCNNode) {
        if root.childNode(withName: "htCJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softForcepsSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softForcepsSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softForcepsSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJQStone(on root: SCNNode) {
        if root.childNode(withName: "htCJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softForcepsSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForcepsSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForcepsSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJQBase(on root: SCNNode) {
        if root.childNode(withName: "htCJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForcepsSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForcepsSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForcepsSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
