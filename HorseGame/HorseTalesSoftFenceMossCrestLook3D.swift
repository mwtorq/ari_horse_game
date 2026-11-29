import SceneKit
import UIKit

/// Soft HT SoftFenceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbwBlooms(on: root)
        addZbwStems(on: root)
        addZbwLeaves(on: root)
        addZbwBees(on: root)
        addZbwDew(on: root)
        addZbwGrass(on: root)
        addZbwButterfly(on: root)
        addZbwStone(on: root)
        addZbwSoil(on: root)
        addZbwCloth(on: root)
        addZbwBase(on: root)
        addZbwShadow(on: root)
        polishSoftFenceMossCrestMaterials(on: root)
    }

    private static func addZbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbwStems(on root: SCNNode) {
        if root.childNode(withName: "htZbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbwBees(on root: SCNNode) {
        if root.childNode(withName: "htZbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbwDew(on root: SCNNode) {
        if root.childNode(withName: "htZbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbwStone(on root: SCNNode) {
        if root.childNode(withName: "htZbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbwBase(on root: SCNNode) {
        if root.childNode(withName: "htZbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
