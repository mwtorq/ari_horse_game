import SceneKit
import UIKit

/// Soft HT SoftClothesIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClothesIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOnjBlooms(on: root)
        addOnjStems(on: root)
        addOnjLeaves(on: root)
        addOnjBees(on: root)
        addOnjDew(on: root)
        addOnjGrass(on: root)
        addOnjButterfly(on: root)
        addOnjStone(on: root)
        addOnjSoil(on: root)
        addOnjCloth(on: root)
        addOnjBase(on: root)
        addOnjShadow(on: root)
        polishSoftClothesIronMossCrestMaterials(on: root)
    }

    private static func addOnjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOnjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClothesIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnjStems(on root: SCNNode) {
        if root.childNode(withName: "htOnjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClothesIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOnjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClothesIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOnjBees(on root: SCNNode) {
        if root.childNode(withName: "htOnjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClothesIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnjDew(on root: SCNNode) {
        if root.childNode(withName: "htOnjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClothesIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOnjGrass(on root: SCNNode) {
        if root.childNode(withName: "htOnjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClothesIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOnjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOnjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClothesIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnjStone(on root: SCNNode) {
        if root.childNode(withName: "htOnjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClothesIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnjSoil(on root: SCNNode) {
        if root.childNode(withName: "htOnjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClothesIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnjCloth(on root: SCNNode) {
        if root.childNode(withName: "htOnjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClothesIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnjBase(on root: SCNNode) {
        if root.childNode(withName: "htOnjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClothesIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnjShadow(on root: SCNNode) {
        if root.childNode(withName: "htOnjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClothesIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClothesIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
