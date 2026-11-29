import SceneKit
import UIKit

/// Soft HT SoftCapstanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapstanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLtqBlooms(on: root)
        addLtqStems(on: root)
        addLtqLeaves(on: root)
        addLtqBees(on: root)
        addLtqDew(on: root)
        addLtqGrass(on: root)
        addLtqButterfly(on: root)
        addLtqStone(on: root)
        addLtqSoil(on: root)
        addLtqCloth(on: root)
        addLtqBase(on: root)
        addLtqShadow(on: root)
        polishSoftCapstanMossCrestMaterials(on: root)
    }

    private static func addLtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapstanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtqStems(on root: SCNNode) {
        if root.childNode(withName: "htLtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapstanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapstanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtqBees(on root: SCNNode) {
        if root.childNode(withName: "htLtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapstanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtqDew(on root: SCNNode) {
        if root.childNode(withName: "htLtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapstanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapstanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapstanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtqStone(on root: SCNNode) {
        if root.childNode(withName: "htLtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapstanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapstanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapstanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtqBase(on root: SCNNode) {
        if root.childNode(withName: "htLtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapstanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapstanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapstanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
