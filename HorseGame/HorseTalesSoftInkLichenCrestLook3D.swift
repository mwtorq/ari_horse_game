import SceneKit
import UIKit

/// Soft HT SoftInkLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addInmBlooms(on: root)
        addInmStems(on: root)
        addInmLeaves(on: root)
        addInmBees(on: root)
        addInmDew(on: root)
        addInmGrass(on: root)
        addInmButterfly(on: root)
        addInmStone(on: root)
        addInmSoil(on: root)
        addInmCloth(on: root)
        addInmBase(on: root)
        addInmShadow(on: root)
        polishSoftInkLichenCrestMaterials(on: root)
    }

    private static func addInmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htInmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInmStems(on root: SCNNode) {
        if root.childNode(withName: "htInmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htInmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addInmBees(on root: SCNNode) {
        if root.childNode(withName: "htInmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInmDew(on root: SCNNode) {
        if root.childNode(withName: "htInmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addInmGrass(on root: SCNNode) {
        if root.childNode(withName: "htInmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addInmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htInmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInmStone(on root: SCNNode) {
        if root.childNode(withName: "htInmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInmSoil(on root: SCNNode) {
        if root.childNode(withName: "htInmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInmCloth(on root: SCNNode) {
        if root.childNode(withName: "htInmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInmBase(on root: SCNNode) {
        if root.childNode(withName: "htInmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInmShadow(on root: SCNNode) {
        if root.childNode(withName: "htInmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
