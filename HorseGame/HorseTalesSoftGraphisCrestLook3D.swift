import SceneKit
import UIKit

/// Soft HT SoftGraphisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGraphisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGrgBlooms(on: root)
        addGrgStems(on: root)
        addGrgLeaves(on: root)
        addGrgBees(on: root)
        addGrgDew(on: root)
        addGrgGrass(on: root)
        addGrgButterfly(on: root)
        addGrgStone(on: root)
        addGrgSoil(on: root)
        addGrgCloth(on: root)
        addGrgBase(on: root)
        addGrgShadow(on: root)
        polishSoftGraphisCrestMaterials(on: root)
    }

    private static func addGrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGraphisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrgStems(on root: SCNNode) {
        if root.childNode(withName: "htGrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGraphisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGraphisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrgBees(on root: SCNNode) {
        if root.childNode(withName: "htGrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGraphisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrgDew(on root: SCNNode) {
        if root.childNode(withName: "htGrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGraphisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGraphisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGraphisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrgStone(on root: SCNNode) {
        if root.childNode(withName: "htGrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGraphisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGraphisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGraphisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrgBase(on root: SCNNode) {
        if root.childNode(withName: "htGrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGraphisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrgShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGraphisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGraphisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
