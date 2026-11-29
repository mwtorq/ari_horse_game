import SceneKit
import UIKit

/// Soft HT SoftFlavocetrariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlavocetrariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSakBlooms(on: root)
        addSakStems(on: root)
        addSakLeaves(on: root)
        addSakBees(on: root)
        addSakDew(on: root)
        addSakGrass(on: root)
        addSakButterfly(on: root)
        addSakStone(on: root)
        addSakSoil(on: root)
        addSakCloth(on: root)
        addSakBase(on: root)
        addSakShadow(on: root)
        polishSoftFlavocetrariaCrestMaterials(on: root)
    }

    private static func addSakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlavocetrariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSakStems(on root: SCNNode) {
        if root.childNode(withName: "htSakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlavocetrariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlavocetrariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSakBees(on root: SCNNode) {
        if root.childNode(withName: "htSakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlavocetrariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSakDew(on root: SCNNode) {
        if root.childNode(withName: "htSakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlavocetrariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSakGrass(on root: SCNNode) {
        if root.childNode(withName: "htSakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlavocetrariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlavocetrariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSakStone(on root: SCNNode) {
        if root.childNode(withName: "htSakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlavocetrariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSakSoil(on root: SCNNode) {
        if root.childNode(withName: "htSakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlavocetrariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSakCloth(on root: SCNNode) {
        if root.childNode(withName: "htSakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlavocetrariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSakBase(on root: SCNNode) {
        if root.childNode(withName: "htSakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlavocetrariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSakShadow(on root: SCNNode) {
        if root.childNode(withName: "htSakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSakShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlavocetrariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlavocetrariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
