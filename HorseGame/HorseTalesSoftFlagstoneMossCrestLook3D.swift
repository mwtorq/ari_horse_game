import SceneKit
import UIKit

/// Soft HT SoftFlagstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVnwBlooms(on: root)
        addVnwStems(on: root)
        addVnwLeaves(on: root)
        addVnwBees(on: root)
        addVnwDew(on: root)
        addVnwGrass(on: root)
        addVnwButterfly(on: root)
        addVnwStone(on: root)
        addVnwSoil(on: root)
        addVnwCloth(on: root)
        addVnwBase(on: root)
        addVnwShadow(on: root)
        polishSoftFlagstoneMossCrestMaterials(on: root)
    }

    private static func addVnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnwStems(on root: SCNNode) {
        if root.childNode(withName: "htVnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVnwBees(on root: SCNNode) {
        if root.childNode(withName: "htVnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnwDew(on root: SCNNode) {
        if root.childNode(withName: "htVnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnwStone(on root: SCNNode) {
        if root.childNode(withName: "htVnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnwBase(on root: SCNNode) {
        if root.childNode(withName: "htVnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
