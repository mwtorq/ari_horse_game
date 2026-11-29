import SceneKit
import UIKit

/// Soft HT SoftGateJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYZBlooms(on: root)
        addAYZStems(on: root)
        addAYZLeaves(on: root)
        addAYZBees(on: root)
        addAYZDew(on: root)
        addAYZGrass(on: root)
        addAYZButterfly(on: root)
        addAYZStone(on: root)
        addAYZSoil(on: root)
        addAYZCloth(on: root)
        addAYZBase(on: root)
        addAYZShadow(on: root)
        polishSoftGateJumpMossCrestMaterials(on: root)
    }

    private static func addAYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYZStems(on root: SCNNode) {
        if root.childNode(withName: "htAYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYZBees(on root: SCNNode) {
        if root.childNode(withName: "htAYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYZDew(on root: SCNNode) {
        if root.childNode(withName: "htAYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYZStone(on root: SCNNode) {
        if root.childNode(withName: "htAYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGateJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGateJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYZBase(on root: SCNNode) {
        if root.childNode(withName: "htAYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGateJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYZShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGateJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
