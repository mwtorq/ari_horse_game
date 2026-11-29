import SceneKit
import UIKit

/// Soft HT SoftDipstickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDipstickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECCBlooms(on: root)
        addECCStems(on: root)
        addECCLeaves(on: root)
        addECCBees(on: root)
        addECCDew(on: root)
        addECCGrass(on: root)
        addECCButterfly(on: root)
        addECCStone(on: root)
        addECCSoil(on: root)
        addECCCloth(on: root)
        addECCBase(on: root)
        addECCShadow(on: root)
        polishSoftDipstickMossCrestMaterials(on: root)
    }

    private static func addECCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDipstickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECCStems(on root: SCNNode) {
        if root.childNode(withName: "htECCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDipstickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDipstickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECCBees(on root: SCNNode) {
        if root.childNode(withName: "htECCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDipstickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECCDew(on root: SCNNode) {
        if root.childNode(withName: "htECCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDipstickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECCGrass(on root: SCNNode) {
        if root.childNode(withName: "htECCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDipstickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDipstickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECCStone(on root: SCNNode) {
        if root.childNode(withName: "htECCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDipstickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECCSoil(on root: SCNNode) {
        if root.childNode(withName: "htECCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDipstickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECCCloth(on root: SCNNode) {
        if root.childNode(withName: "htECCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDipstickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECCBase(on root: SCNNode) {
        if root.childNode(withName: "htECCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDipstickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECCShadow(on root: SCNNode) {
        if root.childNode(withName: "htECCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDipstickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDipstickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
