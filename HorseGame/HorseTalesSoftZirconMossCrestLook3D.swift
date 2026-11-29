import SceneKit
import UIKit

/// Soft HT SoftZirconMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZirconMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOmwBlooms(on: root)
        addOmwStems(on: root)
        addOmwLeaves(on: root)
        addOmwBees(on: root)
        addOmwDew(on: root)
        addOmwGrass(on: root)
        addOmwButterfly(on: root)
        addOmwStone(on: root)
        addOmwSoil(on: root)
        addOmwCloth(on: root)
        addOmwBase(on: root)
        addOmwShadow(on: root)
        polishSoftZirconMossCrestMaterials(on: root)
    }

    private static func addOmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softZirconMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmwStems(on root: SCNNode) {
        if root.childNode(withName: "htOmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softZirconMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softZirconMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOmwBees(on root: SCNNode) {
        if root.childNode(withName: "htOmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softZirconMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmwDew(on root: SCNNode) {
        if root.childNode(withName: "htOmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softZirconMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softZirconMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softZirconMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmwStone(on root: SCNNode) {
        if root.childNode(withName: "htOmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softZirconMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softZirconMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softZirconMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmwBase(on root: SCNNode) {
        if root.childNode(withName: "htOmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softZirconMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softZirconMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZirconMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
