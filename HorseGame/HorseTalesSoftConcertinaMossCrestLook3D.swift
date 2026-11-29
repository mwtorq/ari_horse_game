import SceneKit
import UIKit

/// Soft HT SoftConcertinaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConcertinaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLkuBlooms(on: root)
        addLkuStems(on: root)
        addLkuLeaves(on: root)
        addLkuBees(on: root)
        addLkuDew(on: root)
        addLkuGrass(on: root)
        addLkuButterfly(on: root)
        addLkuStone(on: root)
        addLkuSoil(on: root)
        addLkuCloth(on: root)
        addLkuBase(on: root)
        addLkuShadow(on: root)
        polishSoftConcertinaMossCrestMaterials(on: root)
    }

    private static func addLkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softConcertinaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLkuStems(on root: SCNNode) {
        if root.childNode(withName: "htLkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softConcertinaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softConcertinaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLkuBees(on root: SCNNode) {
        if root.childNode(withName: "htLkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softConcertinaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLkuDew(on root: SCNNode) {
        if root.childNode(withName: "htLkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softConcertinaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htLkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softConcertinaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softConcertinaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLkuStone(on root: SCNNode) {
        if root.childNode(withName: "htLkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softConcertinaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htLkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softConcertinaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htLkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softConcertinaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLkuBase(on root: SCNNode) {
        if root.childNode(withName: "htLkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softConcertinaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htLkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLkuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softConcertinaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConcertinaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
