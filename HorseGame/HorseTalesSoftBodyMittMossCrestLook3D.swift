import SceneKit
import UIKit

/// Soft HT SoftBodyMittMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyMittMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCCBlooms(on: root)
        addBCCStems(on: root)
        addBCCLeaves(on: root)
        addBCCBees(on: root)
        addBCCDew(on: root)
        addBCCGrass(on: root)
        addBCCButterfly(on: root)
        addBCCStone(on: root)
        addBCCSoil(on: root)
        addBCCCloth(on: root)
        addBCCBase(on: root)
        addBCCShadow(on: root)
        polishSoftBodyMittMossCrestMaterials(on: root)
    }

    private static func addBCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyMittMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCCStems(on root: SCNNode) {
        if root.childNode(withName: "htBCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyMittMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyMittMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCCBees(on root: SCNNode) {
        if root.childNode(withName: "htBCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyMittMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCCDew(on root: SCNNode) {
        if root.childNode(withName: "htBCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyMittMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyMittMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyMittMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCCStone(on root: SCNNode) {
        if root.childNode(withName: "htBCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyMittMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBodyMittMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBodyMittMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCCBase(on root: SCNNode) {
        if root.childNode(withName: "htBCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBodyMittMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBodyMittMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyMittMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
