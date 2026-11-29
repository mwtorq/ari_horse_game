import SceneKit
import UIKit

/// Soft HT SoftShimPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShimPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDCBlooms(on: root)
        addBDCStems(on: root)
        addBDCLeaves(on: root)
        addBDCBees(on: root)
        addBDCDew(on: root)
        addBDCGrass(on: root)
        addBDCButterfly(on: root)
        addBDCStone(on: root)
        addBDCSoil(on: root)
        addBDCCloth(on: root)
        addBDCBase(on: root)
        addBDCShadow(on: root)
        polishSoftShimPadMossCrestMaterials(on: root)
    }

    private static func addBDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShimPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDCStems(on root: SCNNode) {
        if root.childNode(withName: "htBDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShimPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShimPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDCBees(on root: SCNNode) {
        if root.childNode(withName: "htBDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShimPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDCDew(on root: SCNNode) {
        if root.childNode(withName: "htBDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShimPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShimPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShimPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDCStone(on root: SCNNode) {
        if root.childNode(withName: "htBDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShimPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDCBase(on root: SCNNode) {
        if root.childNode(withName: "htBDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShimPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
