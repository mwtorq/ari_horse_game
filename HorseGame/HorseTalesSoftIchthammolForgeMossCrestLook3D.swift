import SceneKit
import UIKit

/// Soft HT SoftIchthammolForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIchthammolForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBCBlooms(on: root)
        addFBCStems(on: root)
        addFBCLeaves(on: root)
        addFBCBees(on: root)
        addFBCDew(on: root)
        addFBCGrass(on: root)
        addFBCButterfly(on: root)
        addFBCStone(on: root)
        addFBCSoil(on: root)
        addFBCCloth(on: root)
        addFBCBase(on: root)
        addFBCShadow(on: root)
        polishSoftIchthammolForgeMossCrestMaterials(on: root)
    }

    private static func addFBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIchthammolForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBCStems(on root: SCNNode) {
        if root.childNode(withName: "htFBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIchthammolForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIchthammolForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBCBees(on root: SCNNode) {
        if root.childNode(withName: "htFBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIchthammolForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBCDew(on root: SCNNode) {
        if root.childNode(withName: "htFBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIchthammolForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIchthammolForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIchthammolForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBCStone(on root: SCNNode) {
        if root.childNode(withName: "htFBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIchthammolForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIchthammolForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIchthammolForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBCBase(on root: SCNNode) {
        if root.childNode(withName: "htFBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIchthammolForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIchthammolForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIchthammolForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
