import SceneKit
import UIKit

/// Soft HT SoftTrichodermaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrichodermaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRABlooms(on: root)
        addDRAStems(on: root)
        addDRALeaves(on: root)
        addDRABees(on: root)
        addDRADew(on: root)
        addDRAGrass(on: root)
        addDRAButterfly(on: root)
        addDRAStone(on: root)
        addDRASoil(on: root)
        addDRACloth(on: root)
        addDRABase(on: root)
        addDRAShadow(on: root)
        polishSoftTrichodermaMossCrestMaterials(on: root)
    }

    private static func addDRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrichodermaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRAStems(on root: SCNNode) {
        if root.childNode(withName: "htDRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrichodermaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrichodermaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRABees(on root: SCNNode) {
        if root.childNode(withName: "htDRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrichodermaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRADew(on root: SCNNode) {
        if root.childNode(withName: "htDRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrichodermaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrichodermaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrichodermaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRAStone(on root: SCNNode) {
        if root.childNode(withName: "htDRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrichodermaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRASoil(on root: SCNNode) {
        if root.childNode(withName: "htDRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrichodermaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRACloth(on root: SCNNode) {
        if root.childNode(withName: "htDRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrichodermaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRABase(on root: SCNNode) {
        if root.childNode(withName: "htDRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrichodermaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrichodermaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrichodermaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
