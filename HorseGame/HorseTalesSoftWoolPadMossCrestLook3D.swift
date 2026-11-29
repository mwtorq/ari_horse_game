import SceneKit
import UIKit

/// Soft HT SoftWoolPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoolPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDIBlooms(on: root)
        addBDIStems(on: root)
        addBDILeaves(on: root)
        addBDIBees(on: root)
        addBDIDew(on: root)
        addBDIGrass(on: root)
        addBDIButterfly(on: root)
        addBDIStone(on: root)
        addBDISoil(on: root)
        addBDICloth(on: root)
        addBDIBase(on: root)
        addBDIShadow(on: root)
        polishSoftWoolPadMossCrestMaterials(on: root)
    }

    private static func addBDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoolPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDIStems(on root: SCNNode) {
        if root.childNode(withName: "htBDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoolPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoolPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDIBees(on root: SCNNode) {
        if root.childNode(withName: "htBDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoolPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDIDew(on root: SCNNode) {
        if root.childNode(withName: "htBDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoolPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoolPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoolPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDIStone(on root: SCNNode) {
        if root.childNode(withName: "htBDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoolPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDISoil(on root: SCNNode) {
        if root.childNode(withName: "htBDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoolPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDICloth(on root: SCNNode) {
        if root.childNode(withName: "htBDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoolPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDIBase(on root: SCNNode) {
        if root.childNode(withName: "htBDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoolPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWoolPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoolPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
