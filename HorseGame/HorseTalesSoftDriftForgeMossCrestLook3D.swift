import SceneKit
import UIKit

/// Soft HT SoftDriftForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriftForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYRBlooms(on: root)
        addEYRStems(on: root)
        addEYRLeaves(on: root)
        addEYRBees(on: root)
        addEYRDew(on: root)
        addEYRGrass(on: root)
        addEYRButterfly(on: root)
        addEYRStone(on: root)
        addEYRSoil(on: root)
        addEYRCloth(on: root)
        addEYRBase(on: root)
        addEYRShadow(on: root)
        polishSoftDriftForgeMossCrestMaterials(on: root)
    }

    private static func addEYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriftForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYRStems(on root: SCNNode) {
        if root.childNode(withName: "htEYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriftForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriftForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYRBees(on root: SCNNode) {
        if root.childNode(withName: "htEYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriftForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYRDew(on root: SCNNode) {
        if root.childNode(withName: "htEYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriftForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriftForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriftForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYRStone(on root: SCNNode) {
        if root.childNode(withName: "htEYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriftForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDriftForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDriftForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYRBase(on root: SCNNode) {
        if root.childNode(withName: "htEYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDriftForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDriftForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriftForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
