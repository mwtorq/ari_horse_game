import SceneKit
import UIKit

/// Soft HT SoftSafeTugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafeTugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYEBlooms(on: root)
        addBYEStems(on: root)
        addBYELeaves(on: root)
        addBYEBees(on: root)
        addBYEDew(on: root)
        addBYEGrass(on: root)
        addBYEButterfly(on: root)
        addBYEStone(on: root)
        addBYESoil(on: root)
        addBYECloth(on: root)
        addBYEBase(on: root)
        addBYEShadow(on: root)
        polishSoftSafeTugMossCrestMaterials(on: root)
    }

    private static func addBYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafeTugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYEStems(on root: SCNNode) {
        if root.childNode(withName: "htBYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafeTugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafeTugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYEBees(on root: SCNNode) {
        if root.childNode(withName: "htBYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafeTugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYEDew(on root: SCNNode) {
        if root.childNode(withName: "htBYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafeTugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafeTugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafeTugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYEStone(on root: SCNNode) {
        if root.childNode(withName: "htBYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafeTugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYESoil(on root: SCNNode) {
        if root.childNode(withName: "htBYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafeTugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYECloth(on root: SCNNode) {
        if root.childNode(withName: "htBYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafeTugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYEBase(on root: SCNNode) {
        if root.childNode(withName: "htBYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafeTugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafeTugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafeTugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
