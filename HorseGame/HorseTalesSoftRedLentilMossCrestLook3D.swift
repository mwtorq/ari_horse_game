import SceneKit
import UIKit

/// Soft HT SoftRedLentilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedLentilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACCBlooms(on: root)
        addACCStems(on: root)
        addACCLeaves(on: root)
        addACCBees(on: root)
        addACCDew(on: root)
        addACCGrass(on: root)
        addACCButterfly(on: root)
        addACCStone(on: root)
        addACCSoil(on: root)
        addACCCloth(on: root)
        addACCBase(on: root)
        addACCShadow(on: root)
        polishSoftRedLentilMossCrestMaterials(on: root)
    }

    private static func addACCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedLentilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACCStems(on root: SCNNode) {
        if root.childNode(withName: "htACCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedLentilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedLentilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACCBees(on root: SCNNode) {
        if root.childNode(withName: "htACCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedLentilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACCDew(on root: SCNNode) {
        if root.childNode(withName: "htACCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedLentilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACCGrass(on root: SCNNode) {
        if root.childNode(withName: "htACCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedLentilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedLentilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACCStone(on root: SCNNode) {
        if root.childNode(withName: "htACCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedLentilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACCSoil(on root: SCNNode) {
        if root.childNode(withName: "htACCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedLentilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACCCloth(on root: SCNNode) {
        if root.childNode(withName: "htACCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedLentilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACCBase(on root: SCNNode) {
        if root.childNode(withName: "htACCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedLentilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACCShadow(on root: SCNNode) {
        if root.childNode(withName: "htACCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedLentilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedLentilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
