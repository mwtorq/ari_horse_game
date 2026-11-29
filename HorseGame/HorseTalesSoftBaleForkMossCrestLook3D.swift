import SceneKit
import UIKit

/// Soft HT SoftBaleForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaleForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAZBlooms(on: root)
        addCAZStems(on: root)
        addCAZLeaves(on: root)
        addCAZBees(on: root)
        addCAZDew(on: root)
        addCAZGrass(on: root)
        addCAZButterfly(on: root)
        addCAZStone(on: root)
        addCAZSoil(on: root)
        addCAZCloth(on: root)
        addCAZBase(on: root)
        addCAZShadow(on: root)
        polishSoftBaleForkMossCrestMaterials(on: root)
    }

    private static func addCAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaleForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAZStems(on root: SCNNode) {
        if root.childNode(withName: "htCAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaleForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaleForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAZBees(on root: SCNNode) {
        if root.childNode(withName: "htCAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaleForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAZDew(on root: SCNNode) {
        if root.childNode(withName: "htCAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaleForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaleForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaleForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAZStone(on root: SCNNode) {
        if root.childNode(withName: "htCAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaleForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaleForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaleForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAZBase(on root: SCNNode) {
        if root.childNode(withName: "htCAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaleForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAZShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaleForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaleForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
