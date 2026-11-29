import SceneKit
import UIKit

/// Soft HT SoftBootTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFCBlooms(on: root)
        addBFCStems(on: root)
        addBFCLeaves(on: root)
        addBFCBees(on: root)
        addBFCDew(on: root)
        addBFCGrass(on: root)
        addBFCButterfly(on: root)
        addBFCStone(on: root)
        addBFCSoil(on: root)
        addBFCCloth(on: root)
        addBFCBase(on: root)
        addBFCShadow(on: root)
        polishSoftBootTreeMossCrestMaterials(on: root)
    }

    private static func addBFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFCStems(on root: SCNNode) {
        if root.childNode(withName: "htBFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFCBees(on root: SCNNode) {
        if root.childNode(withName: "htBFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFCDew(on root: SCNNode) {
        if root.childNode(withName: "htBFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFCStone(on root: SCNNode) {
        if root.childNode(withName: "htBFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFCBase(on root: SCNNode) {
        if root.childNode(withName: "htBFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
