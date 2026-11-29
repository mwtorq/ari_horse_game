import SceneKit
import UIKit

/// Soft HT SoftDodoPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDodoPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOIBlooms(on: root)
        addBOIStems(on: root)
        addBOILeaves(on: root)
        addBOIBees(on: root)
        addBOIDew(on: root)
        addBOIGrass(on: root)
        addBOIButterfly(on: root)
        addBOIStone(on: root)
        addBOISoil(on: root)
        addBOICloth(on: root)
        addBOIBase(on: root)
        addBOIShadow(on: root)
        polishSoftDodoPenMossCrestMaterials(on: root)
    }

    private static func addBOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDodoPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOIStems(on root: SCNNode) {
        if root.childNode(withName: "htBOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDodoPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOILeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDodoPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOIBees(on root: SCNNode) {
        if root.childNode(withName: "htBOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDodoPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOIDew(on root: SCNNode) {
        if root.childNode(withName: "htBOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDodoPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDodoPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDodoPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOIStone(on root: SCNNode) {
        if root.childNode(withName: "htBOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDodoPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOISoil(on root: SCNNode) {
        if root.childNode(withName: "htBOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOISoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDodoPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOICloth(on root: SCNNode) {
        if root.childNode(withName: "htBOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOICloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDodoPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOIBase(on root: SCNNode) {
        if root.childNode(withName: "htBOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDodoPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOIShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDodoPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDodoPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
