import SceneKit
import UIKit

/// Soft HT SoftBlueberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKMBlooms(on: root)
        addAKMStems(on: root)
        addAKMLeaves(on: root)
        addAKMBees(on: root)
        addAKMDew(on: root)
        addAKMGrass(on: root)
        addAKMButterfly(on: root)
        addAKMStone(on: root)
        addAKMSoil(on: root)
        addAKMCloth(on: root)
        addAKMBase(on: root)
        addAKMShadow(on: root)
        polishSoftBlueberryRowMossCrestMaterials(on: root)
    }

    private static func addAKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKMStems(on root: SCNNode) {
        if root.childNode(withName: "htAKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKMBees(on root: SCNNode) {
        if root.childNode(withName: "htAKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKMDew(on root: SCNNode) {
        if root.childNode(withName: "htAKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKMStone(on root: SCNNode) {
        if root.childNode(withName: "htAKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlueberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlueberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKMBase(on root: SCNNode) {
        if root.childNode(withName: "htAKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlueberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlueberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
