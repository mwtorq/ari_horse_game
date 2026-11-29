import SceneKit
import UIKit

/// Soft HT SoftOverlookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOverlookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbmBlooms(on: root)
        addFbmStems(on: root)
        addFbmLeaves(on: root)
        addFbmBees(on: root)
        addFbmDew(on: root)
        addFbmGrass(on: root)
        addFbmButterfly(on: root)
        addFbmStone(on: root)
        addFbmSoil(on: root)
        addFbmCloth(on: root)
        addFbmBase(on: root)
        addFbmShadow(on: root)
        polishSoftOverlookMossCrestMaterials(on: root)
    }

    private static func addFbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softOverlookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbmStems(on root: SCNNode) {
        if root.childNode(withName: "htFbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softOverlookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softOverlookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbmBees(on root: SCNNode) {
        if root.childNode(withName: "htFbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softOverlookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbmDew(on root: SCNNode) {
        if root.childNode(withName: "htFbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softOverlookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softOverlookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softOverlookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbmStone(on root: SCNNode) {
        if root.childNode(withName: "htFbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softOverlookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOverlookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOverlookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbmBase(on root: SCNNode) {
        if root.childNode(withName: "htFbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOverlookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbmShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOverlookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOverlookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
