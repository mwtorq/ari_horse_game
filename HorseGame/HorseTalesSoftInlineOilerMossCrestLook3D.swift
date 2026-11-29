import SceneKit
import UIKit

/// Soft HT SoftInlineOilerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInlineOilerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELRBlooms(on: root)
        addELRStems(on: root)
        addELRLeaves(on: root)
        addELRBees(on: root)
        addELRDew(on: root)
        addELRGrass(on: root)
        addELRButterfly(on: root)
        addELRStone(on: root)
        addELRSoil(on: root)
        addELRCloth(on: root)
        addELRBase(on: root)
        addELRShadow(on: root)
        polishSoftInlineOilerMossCrestMaterials(on: root)
    }

    private static func addELRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInlineOilerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELRStems(on root: SCNNode) {
        if root.childNode(withName: "htELRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInlineOilerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInlineOilerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELRBees(on root: SCNNode) {
        if root.childNode(withName: "htELRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInlineOilerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELRDew(on root: SCNNode) {
        if root.childNode(withName: "htELRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInlineOilerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELRGrass(on root: SCNNode) {
        if root.childNode(withName: "htELRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInlineOilerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInlineOilerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELRStone(on root: SCNNode) {
        if root.childNode(withName: "htELRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInlineOilerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELRSoil(on root: SCNNode) {
        if root.childNode(withName: "htELRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInlineOilerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELRCloth(on root: SCNNode) {
        if root.childNode(withName: "htELRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInlineOilerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELRBase(on root: SCNNode) {
        if root.childNode(withName: "htELRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInlineOilerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELRShadow(on root: SCNNode) {
        if root.childNode(withName: "htELRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInlineOilerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInlineOilerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
