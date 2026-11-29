import SceneKit
import UIKit

/// Soft HT SoftFuligoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuligoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLpwBlooms(on: root)
        addLpwStems(on: root)
        addLpwLeaves(on: root)
        addLpwBees(on: root)
        addLpwDew(on: root)
        addLpwGrass(on: root)
        addLpwButterfly(on: root)
        addLpwStone(on: root)
        addLpwSoil(on: root)
        addLpwCloth(on: root)
        addLpwBase(on: root)
        addLpwShadow(on: root)
        polishSoftFuligoCrestMaterials(on: root)
    }

    private static func addLpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuligoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpwStems(on root: SCNNode) {
        if root.childNode(withName: "htLpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuligoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuligoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpwBees(on root: SCNNode) {
        if root.childNode(withName: "htLpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuligoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpwDew(on root: SCNNode) {
        if root.childNode(withName: "htLpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuligoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuligoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuligoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpwStone(on root: SCNNode) {
        if root.childNode(withName: "htLpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuligoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuligoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuligoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpwBase(on root: SCNNode) {
        if root.childNode(withName: "htLpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuligoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFuligoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuligoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
