import SceneKit
import UIKit

/// Soft HT SoftLickItMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLickItMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVCBlooms(on: root)
        addAVCStems(on: root)
        addAVCLeaves(on: root)
        addAVCBees(on: root)
        addAVCDew(on: root)
        addAVCGrass(on: root)
        addAVCButterfly(on: root)
        addAVCStone(on: root)
        addAVCSoil(on: root)
        addAVCCloth(on: root)
        addAVCBase(on: root)
        addAVCShadow(on: root)
        polishSoftLickItMossCrestMaterials(on: root)
    }

    private static func addAVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLickItMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVCStems(on root: SCNNode) {
        if root.childNode(withName: "htAVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLickItMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLickItMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVCBees(on root: SCNNode) {
        if root.childNode(withName: "htAVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLickItMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVCDew(on root: SCNNode) {
        if root.childNode(withName: "htAVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLickItMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLickItMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLickItMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVCStone(on root: SCNNode) {
        if root.childNode(withName: "htAVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLickItMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLickItMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLickItMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVCBase(on root: SCNNode) {
        if root.childNode(withName: "htAVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLickItMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLickItMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLickItMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
