import SceneKit
import UIKit

/// Soft HT SoftCalendulaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIOBlooms(on: root)
        addAIOStems(on: root)
        addAIOLeaves(on: root)
        addAIOBees(on: root)
        addAIODew(on: root)
        addAIOGrass(on: root)
        addAIOButterfly(on: root)
        addAIOStone(on: root)
        addAIOSoil(on: root)
        addAIOCloth(on: root)
        addAIOBase(on: root)
        addAIOShadow(on: root)
        polishSoftCalendulaRowMossCrestMaterials(on: root)
    }

    private static func addAIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIOStems(on root: SCNNode) {
        if root.childNode(withName: "htAIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIOBees(on root: SCNNode) {
        if root.childNode(withName: "htAIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIODew(on root: SCNNode) {
        if root.childNode(withName: "htAIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIOStone(on root: SCNNode) {
        if root.childNode(withName: "htAIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalendulaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalendulaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIOBase(on root: SCNNode) {
        if root.childNode(withName: "htAIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalendulaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalendulaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
