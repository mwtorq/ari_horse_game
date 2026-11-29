import SceneKit
import UIKit

/// Soft HT SoftRimSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHTBlooms(on: root)
        addKHTStems(on: root)
        addKHTLeaves(on: root)
        addKHTBees(on: root)
        addKHTDew(on: root)
        addKHTGrass(on: root)
        addKHTButterfly(on: root)
        addKHTStone(on: root)
        addKHTSoil(on: root)
        addKHTCloth(on: root)
        addKHTBase(on: root)
        addKHTShadow(on: root)
        polishSoftRimSignBarnMossCrestMaterials(on: root)
    }

    private static func addKHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHTStems(on root: SCNNode) {
        if root.childNode(withName: "htKHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHTBees(on root: SCNNode) {
        if root.childNode(withName: "htKHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHTDew(on root: SCNNode) {
        if root.childNode(withName: "htKHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHTStone(on root: SCNNode) {
        if root.childNode(withName: "htKHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHTBase(on root: SCNNode) {
        if root.childNode(withName: "htKHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
