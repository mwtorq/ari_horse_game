import SceneKit
import UIKit

/// Soft HT SoftMouseTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMouseTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGCBlooms(on: root)
        addBGCStems(on: root)
        addBGCLeaves(on: root)
        addBGCBees(on: root)
        addBGCDew(on: root)
        addBGCGrass(on: root)
        addBGCButterfly(on: root)
        addBGCStone(on: root)
        addBGCSoil(on: root)
        addBGCCloth(on: root)
        addBGCBase(on: root)
        addBGCShadow(on: root)
        polishSoftMouseTrapMossCrestMaterials(on: root)
    }

    private static func addBGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMouseTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGCStems(on root: SCNNode) {
        if root.childNode(withName: "htBGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMouseTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMouseTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGCBees(on root: SCNNode) {
        if root.childNode(withName: "htBGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMouseTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGCDew(on root: SCNNode) {
        if root.childNode(withName: "htBGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMouseTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMouseTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMouseTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGCStone(on root: SCNNode) {
        if root.childNode(withName: "htBGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMouseTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMouseTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMouseTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGCBase(on root: SCNNode) {
        if root.childNode(withName: "htBGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMouseTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMouseTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMouseTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
