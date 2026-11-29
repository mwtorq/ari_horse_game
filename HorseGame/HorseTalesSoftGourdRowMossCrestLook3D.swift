import SceneKit
import UIKit

/// Soft HT SoftGourdRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGourdRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJRBlooms(on: root)
        addAJRStems(on: root)
        addAJRLeaves(on: root)
        addAJRBees(on: root)
        addAJRDew(on: root)
        addAJRGrass(on: root)
        addAJRButterfly(on: root)
        addAJRStone(on: root)
        addAJRSoil(on: root)
        addAJRCloth(on: root)
        addAJRBase(on: root)
        addAJRShadow(on: root)
        polishSoftGourdRowMossCrestMaterials(on: root)
    }

    private static func addAJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGourdRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJRStems(on root: SCNNode) {
        if root.childNode(withName: "htAJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGourdRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGourdRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJRBees(on root: SCNNode) {
        if root.childNode(withName: "htAJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGourdRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJRDew(on root: SCNNode) {
        if root.childNode(withName: "htAJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGourdRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGourdRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGourdRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJRStone(on root: SCNNode) {
        if root.childNode(withName: "htAJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGourdRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGourdRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGourdRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJRBase(on root: SCNNode) {
        if root.childNode(withName: "htAJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGourdRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGourdRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGourdRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
