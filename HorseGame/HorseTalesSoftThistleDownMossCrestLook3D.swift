import SceneKit
import UIKit

/// Soft HT SoftThistleDownMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThistleDownMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVckBlooms(on: root)
        addVckStems(on: root)
        addVckLeaves(on: root)
        addVckBees(on: root)
        addVckDew(on: root)
        addVckGrass(on: root)
        addVckButterfly(on: root)
        addVckStone(on: root)
        addVckSoil(on: root)
        addVckCloth(on: root)
        addVckBase(on: root)
        addVckShadow(on: root)
        polishSoftThistleDownMossCrestMaterials(on: root)
    }

    private static func addVckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softThistleDownMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVckStems(on root: SCNNode) {
        if root.childNode(withName: "htVckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softThistleDownMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softThistleDownMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVckBees(on root: SCNNode) {
        if root.childNode(withName: "htVckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softThistleDownMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVckDew(on root: SCNNode) {
        if root.childNode(withName: "htVckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softThistleDownMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVckGrass(on root: SCNNode) {
        if root.childNode(withName: "htVckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softThistleDownMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softThistleDownMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVckStone(on root: SCNNode) {
        if root.childNode(withName: "htVckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softThistleDownMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVckSoil(on root: SCNNode) {
        if root.childNode(withName: "htVckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThistleDownMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVckCloth(on root: SCNNode) {
        if root.childNode(withName: "htVckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThistleDownMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVckBase(on root: SCNNode) {
        if root.childNode(withName: "htVckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThistleDownMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVckShadow(on root: SCNNode) {
        if root.childNode(withName: "htVckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVckShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThistleDownMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThistleDownMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
