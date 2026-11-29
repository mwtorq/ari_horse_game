import SceneKit
import UIKit

/// Soft HT SoftLadybugReleaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadybugReleaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRMBlooms(on: root)
        addDRMStems(on: root)
        addDRMLeaves(on: root)
        addDRMBees(on: root)
        addDRMDew(on: root)
        addDRMGrass(on: root)
        addDRMButterfly(on: root)
        addDRMStone(on: root)
        addDRMSoil(on: root)
        addDRMCloth(on: root)
        addDRMBase(on: root)
        addDRMShadow(on: root)
        polishSoftLadybugReleaseMossCrestMaterials(on: root)
    }

    private static func addDRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadybugReleaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRMStems(on root: SCNNode) {
        if root.childNode(withName: "htDRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadybugReleaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadybugReleaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRMBees(on root: SCNNode) {
        if root.childNode(withName: "htDRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadybugReleaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRMDew(on root: SCNNode) {
        if root.childNode(withName: "htDRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadybugReleaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadybugReleaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadybugReleaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRMStone(on root: SCNNode) {
        if root.childNode(withName: "htDRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadybugReleaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLadybugReleaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLadybugReleaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRMBase(on root: SCNNode) {
        if root.childNode(withName: "htDRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLadybugReleaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLadybugReleaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadybugReleaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
