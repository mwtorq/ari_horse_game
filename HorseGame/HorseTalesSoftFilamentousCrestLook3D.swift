import SceneKit
import UIKit

/// Soft HT SoftFilamentousCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilamentousCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAewBlooms(on: root)
        addAewStems(on: root)
        addAewLeaves(on: root)
        addAewBees(on: root)
        addAewDew(on: root)
        addAewGrass(on: root)
        addAewButterfly(on: root)
        addAewStone(on: root)
        addAewSoil(on: root)
        addAewCloth(on: root)
        addAewBase(on: root)
        addAewShadow(on: root)
        polishSoftFilamentousCrestMaterials(on: root)
    }

    private static func addAewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilamentousCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAewStems(on root: SCNNode) {
        if root.childNode(withName: "htAewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilamentousCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilamentousCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAewBees(on root: SCNNode) {
        if root.childNode(withName: "htAewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilamentousCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAewDew(on root: SCNNode) {
        if root.childNode(withName: "htAewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilamentousCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAewGrass(on root: SCNNode) {
        if root.childNode(withName: "htAewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilamentousCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilamentousCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAewStone(on root: SCNNode) {
        if root.childNode(withName: "htAewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilamentousCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAewSoil(on root: SCNNode) {
        if root.childNode(withName: "htAewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFilamentousCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAewCloth(on root: SCNNode) {
        if root.childNode(withName: "htAewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFilamentousCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAewBase(on root: SCNNode) {
        if root.childNode(withName: "htAewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFilamentousCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAewShadow(on root: SCNNode) {
        if root.childNode(withName: "htAewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAewShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFilamentousCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilamentousCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
