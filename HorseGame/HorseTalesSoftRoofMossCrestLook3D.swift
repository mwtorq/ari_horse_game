import SceneKit
import UIKit

/// Soft HT SoftRoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRofBlooms(on: root)
        addRofStems(on: root)
        addRofLeaves(on: root)
        addRofBees(on: root)
        addRofDew(on: root)
        addRofGrass(on: root)
        addRofButterfly(on: root)
        addRofStone(on: root)
        addRofSoil(on: root)
        addRofCloth(on: root)
        addRofBase(on: root)
        addRofShadow(on: root)
        polishSoftRoofMossCrestMaterials(on: root)
    }

    private static func addRofBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRofBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRofStems(on root: SCNNode) {
        if root.childNode(withName: "htRofStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRofLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRofLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRofBees(on root: SCNNode) {
        if root.childNode(withName: "htRofBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRofDew(on root: SCNNode) {
        if root.childNode(withName: "htRofDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRofGrass(on root: SCNNode) {
        if root.childNode(withName: "htRofGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRofButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRofButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRofStone(on root: SCNNode) {
        if root.childNode(withName: "htRofStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRofSoil(on root: SCNNode) {
        if root.childNode(withName: "htRofSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRofCloth(on root: SCNNode) {
        if root.childNode(withName: "htRofCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRofBase(on root: SCNNode) {
        if root.childNode(withName: "htRofBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRofShadow(on root: SCNNode) {
        if root.childNode(withName: "htRofShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRofShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
