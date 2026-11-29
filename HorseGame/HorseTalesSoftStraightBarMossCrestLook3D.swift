import SceneKit
import UIKit

/// Soft HT SoftStraightBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStraightBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFQBlooms(on: root)
        addCFQStems(on: root)
        addCFQLeaves(on: root)
        addCFQBees(on: root)
        addCFQDew(on: root)
        addCFQGrass(on: root)
        addCFQButterfly(on: root)
        addCFQStone(on: root)
        addCFQSoil(on: root)
        addCFQCloth(on: root)
        addCFQBase(on: root)
        addCFQShadow(on: root)
        polishSoftStraightBarMossCrestMaterials(on: root)
    }

    private static func addCFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStraightBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFQStems(on root: SCNNode) {
        if root.childNode(withName: "htCFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStraightBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStraightBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFQBees(on root: SCNNode) {
        if root.childNode(withName: "htCFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStraightBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFQDew(on root: SCNNode) {
        if root.childNode(withName: "htCFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStraightBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStraightBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStraightBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFQStone(on root: SCNNode) {
        if root.childNode(withName: "htCFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStraightBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStraightBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStraightBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFQBase(on root: SCNNode) {
        if root.childNode(withName: "htCFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStraightBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStraightBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStraightBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
