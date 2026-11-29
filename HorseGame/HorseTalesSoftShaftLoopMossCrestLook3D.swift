import SceneKit
import UIKit

/// Soft HT SoftShaftLoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftLoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLdwBlooms(on: root)
        addLdwStems(on: root)
        addLdwLeaves(on: root)
        addLdwBees(on: root)
        addLdwDew(on: root)
        addLdwGrass(on: root)
        addLdwButterfly(on: root)
        addLdwStone(on: root)
        addLdwSoil(on: root)
        addLdwCloth(on: root)
        addLdwBase(on: root)
        addLdwShadow(on: root)
        polishSoftShaftLoopMossCrestMaterials(on: root)
    }

    private static func addLdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftLoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdwStems(on root: SCNNode) {
        if root.childNode(withName: "htLdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftLoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftLoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLdwBees(on root: SCNNode) {
        if root.childNode(withName: "htLdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftLoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdwDew(on root: SCNNode) {
        if root.childNode(withName: "htLdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftLoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftLoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftLoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdwStone(on root: SCNNode) {
        if root.childNode(withName: "htLdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftLoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftLoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftLoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdwBase(on root: SCNNode) {
        if root.childNode(withName: "htLdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftLoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftLoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftLoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
