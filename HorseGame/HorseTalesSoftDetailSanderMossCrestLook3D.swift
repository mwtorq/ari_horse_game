import SceneKit
import UIKit

/// Soft HT SoftDetailSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDetailSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJCBlooms(on: root)
        addDJCStems(on: root)
        addDJCLeaves(on: root)
        addDJCBees(on: root)
        addDJCDew(on: root)
        addDJCGrass(on: root)
        addDJCButterfly(on: root)
        addDJCStone(on: root)
        addDJCSoil(on: root)
        addDJCCloth(on: root)
        addDJCBase(on: root)
        addDJCShadow(on: root)
        polishSoftDetailSanderMossCrestMaterials(on: root)
    }

    private static func addDJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDetailSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJCStems(on root: SCNNode) {
        if root.childNode(withName: "htDJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDetailSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDetailSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJCBees(on root: SCNNode) {
        if root.childNode(withName: "htDJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDetailSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJCDew(on root: SCNNode) {
        if root.childNode(withName: "htDJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDetailSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDetailSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDetailSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJCStone(on root: SCNNode) {
        if root.childNode(withName: "htDJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDetailSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDetailSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDetailSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJCBase(on root: SCNNode) {
        if root.childNode(withName: "htDJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDetailSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDetailSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDetailSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
