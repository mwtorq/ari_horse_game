import SceneKit
import UIKit

/// Soft HT SoftValleyFloorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValleyFloorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbmBlooms(on: root)
        addZbmStems(on: root)
        addZbmLeaves(on: root)
        addZbmBees(on: root)
        addZbmDew(on: root)
        addZbmGrass(on: root)
        addZbmButterfly(on: root)
        addZbmStone(on: root)
        addZbmSoil(on: root)
        addZbmCloth(on: root)
        addZbmBase(on: root)
        addZbmShadow(on: root)
        polishSoftValleyFloorMossCrestMaterials(on: root)
    }

    private static func addZbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softValleyFloorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbmStems(on root: SCNNode) {
        if root.childNode(withName: "htZbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softValleyFloorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softValleyFloorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbmBees(on root: SCNNode) {
        if root.childNode(withName: "htZbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softValleyFloorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbmDew(on root: SCNNode) {
        if root.childNode(withName: "htZbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softValleyFloorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softValleyFloorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softValleyFloorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbmStone(on root: SCNNode) {
        if root.childNode(withName: "htZbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softValleyFloorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyFloorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyFloorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbmBase(on root: SCNNode) {
        if root.childNode(withName: "htZbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyFloorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyFloorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValleyFloorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
