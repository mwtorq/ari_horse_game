import SceneKit
import UIKit

/// Soft HT SoftSaddlePadGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJZBlooms(on: root)
        addFJZStems(on: root)
        addFJZLeaves(on: root)
        addFJZBees(on: root)
        addFJZDew(on: root)
        addFJZGrass(on: root)
        addFJZButterfly(on: root)
        addFJZStone(on: root)
        addFJZSoil(on: root)
        addFJZCloth(on: root)
        addFJZBase(on: root)
        addFJZShadow(on: root)
        polishSoftSaddlePadGelMossCrestMaterials(on: root)
    }

    private static func addFJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJZStems(on root: SCNNode) {
        if root.childNode(withName: "htFJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJZBees(on root: SCNNode) {
        if root.childNode(withName: "htFJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJZDew(on root: SCNNode) {
        if root.childNode(withName: "htFJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJZStone(on root: SCNNode) {
        if root.childNode(withName: "htFJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePadGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePadGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJZBase(on root: SCNNode) {
        if root.childNode(withName: "htFJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePadGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddlePadGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
