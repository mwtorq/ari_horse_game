import SceneKit
import UIKit

/// Soft HT SoftCiderJugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCiderJugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWeqBlooms(on: root)
        addWeqStems(on: root)
        addWeqLeaves(on: root)
        addWeqBees(on: root)
        addWeqDew(on: root)
        addWeqGrass(on: root)
        addWeqButterfly(on: root)
        addWeqStone(on: root)
        addWeqSoil(on: root)
        addWeqCloth(on: root)
        addWeqBase(on: root)
        addWeqShadow(on: root)
        polishSoftCiderJugMossCrestMaterials(on: root)
    }

    private static func addWeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCiderJugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWeqStems(on root: SCNNode) {
        if root.childNode(withName: "htWeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCiderJugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCiderJugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWeqBees(on root: SCNNode) {
        if root.childNode(withName: "htWeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCiderJugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWeqDew(on root: SCNNode) {
        if root.childNode(withName: "htWeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCiderJugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCiderJugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCiderJugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWeqStone(on root: SCNNode) {
        if root.childNode(withName: "htWeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCiderJugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCiderJugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCiderJugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWeqBase(on root: SCNNode) {
        if root.childNode(withName: "htWeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCiderJugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWeqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCiderJugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCiderJugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
