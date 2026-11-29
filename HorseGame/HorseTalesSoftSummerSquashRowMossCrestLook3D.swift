import SceneKit
import UIKit

/// Soft HT SoftSummerSquashRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerSquashRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJMBlooms(on: root)
        addAJMStems(on: root)
        addAJMLeaves(on: root)
        addAJMBees(on: root)
        addAJMDew(on: root)
        addAJMGrass(on: root)
        addAJMButterfly(on: root)
        addAJMStone(on: root)
        addAJMSoil(on: root)
        addAJMCloth(on: root)
        addAJMBase(on: root)
        addAJMShadow(on: root)
        polishSoftSummerSquashRowMossCrestMaterials(on: root)
    }

    private static func addAJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerSquashRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJMStems(on root: SCNNode) {
        if root.childNode(withName: "htAJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerSquashRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerSquashRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJMBees(on root: SCNNode) {
        if root.childNode(withName: "htAJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerSquashRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJMDew(on root: SCNNode) {
        if root.childNode(withName: "htAJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerSquashRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerSquashRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerSquashRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJMStone(on root: SCNNode) {
        if root.childNode(withName: "htAJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerSquashRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerSquashRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerSquashRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJMBase(on root: SCNNode) {
        if root.childNode(withName: "htAJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerSquashRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerSquashRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerSquashRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
