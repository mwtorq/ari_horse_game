import SceneKit
import UIKit

/// Soft HT SoftPadBoxForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadBoxForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZMBlooms(on: root)
        addEZMStems(on: root)
        addEZMLeaves(on: root)
        addEZMBees(on: root)
        addEZMDew(on: root)
        addEZMGrass(on: root)
        addEZMButterfly(on: root)
        addEZMStone(on: root)
        addEZMSoil(on: root)
        addEZMCloth(on: root)
        addEZMBase(on: root)
        addEZMShadow(on: root)
        polishSoftPadBoxForgeMossCrestMaterials(on: root)
    }

    private static func addEZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadBoxForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZMStems(on root: SCNNode) {
        if root.childNode(withName: "htEZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadBoxForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadBoxForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZMBees(on root: SCNNode) {
        if root.childNode(withName: "htEZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadBoxForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZMDew(on root: SCNNode) {
        if root.childNode(withName: "htEZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadBoxForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadBoxForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadBoxForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZMStone(on root: SCNNode) {
        if root.childNode(withName: "htEZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadBoxForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPadBoxForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPadBoxForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZMBase(on root: SCNNode) {
        if root.childNode(withName: "htEZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPadBoxForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPadBoxForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadBoxForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
