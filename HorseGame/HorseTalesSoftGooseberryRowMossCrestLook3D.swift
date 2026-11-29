import SceneKit
import UIKit

/// Soft HT SoftGooseberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGooseberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKPBlooms(on: root)
        addAKPStems(on: root)
        addAKPLeaves(on: root)
        addAKPBees(on: root)
        addAKPDew(on: root)
        addAKPGrass(on: root)
        addAKPButterfly(on: root)
        addAKPStone(on: root)
        addAKPSoil(on: root)
        addAKPCloth(on: root)
        addAKPBase(on: root)
        addAKPShadow(on: root)
        polishSoftGooseberryRowMossCrestMaterials(on: root)
    }

    private static func addAKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGooseberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKPStems(on root: SCNNode) {
        if root.childNode(withName: "htAKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGooseberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGooseberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKPBees(on root: SCNNode) {
        if root.childNode(withName: "htAKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGooseberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKPDew(on root: SCNNode) {
        if root.childNode(withName: "htAKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGooseberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGooseberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGooseberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKPStone(on root: SCNNode) {
        if root.childNode(withName: "htAKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGooseberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGooseberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGooseberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKPBase(on root: SCNNode) {
        if root.childNode(withName: "htAKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGooseberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGooseberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGooseberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
