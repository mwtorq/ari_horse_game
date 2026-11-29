import SceneKit
import UIKit

/// Soft HT SoftBodyProtectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyProtectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEXBlooms(on: root)
        addBEXStems(on: root)
        addBEXLeaves(on: root)
        addBEXBees(on: root)
        addBEXDew(on: root)
        addBEXGrass(on: root)
        addBEXButterfly(on: root)
        addBEXStone(on: root)
        addBEXSoil(on: root)
        addBEXCloth(on: root)
        addBEXBase(on: root)
        addBEXShadow(on: root)
        polishSoftBodyProtectorMossCrestMaterials(on: root)
    }

    private static func addBEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyProtectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEXStems(on root: SCNNode) {
        if root.childNode(withName: "htBEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyProtectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyProtectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEXBees(on root: SCNNode) {
        if root.childNode(withName: "htBEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyProtectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEXDew(on root: SCNNode) {
        if root.childNode(withName: "htBEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyProtectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyProtectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyProtectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEXStone(on root: SCNNode) {
        if root.childNode(withName: "htBEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyProtectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBodyProtectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBodyProtectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEXBase(on root: SCNNode) {
        if root.childNode(withName: "htBEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBodyProtectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBodyProtectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyProtectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
