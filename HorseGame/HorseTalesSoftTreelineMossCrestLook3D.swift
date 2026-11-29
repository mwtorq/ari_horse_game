import SceneKit
import UIKit

/// Soft HT SoftTreelineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreelineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDkwBlooms(on: root)
        addDkwStems(on: root)
        addDkwLeaves(on: root)
        addDkwBees(on: root)
        addDkwDew(on: root)
        addDkwGrass(on: root)
        addDkwButterfly(on: root)
        addDkwStone(on: root)
        addDkwSoil(on: root)
        addDkwCloth(on: root)
        addDkwBase(on: root)
        addDkwShadow(on: root)
        polishSoftTreelineMossCrestMaterials(on: root)
    }

    private static func addDkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreelineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkwStems(on root: SCNNode) {
        if root.childNode(withName: "htDkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreelineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreelineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDkwBees(on root: SCNNode) {
        if root.childNode(withName: "htDkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreelineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkwDew(on root: SCNNode) {
        if root.childNode(withName: "htDkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreelineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreelineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreelineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkwStone(on root: SCNNode) {
        if root.childNode(withName: "htDkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreelineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreelineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreelineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkwBase(on root: SCNNode) {
        if root.childNode(withName: "htDkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreelineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreelineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreelineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
