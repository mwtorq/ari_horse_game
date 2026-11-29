import SceneKit
import UIKit

/// Soft HT SoftBlueberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFowBlooms(on: root)
        addFowStems(on: root)
        addFowLeaves(on: root)
        addFowBees(on: root)
        addFowDew(on: root)
        addFowGrass(on: root)
        addFowButterfly(on: root)
        addFowStone(on: root)
        addFowSoil(on: root)
        addFowCloth(on: root)
        addFowBase(on: root)
        addFowShadow(on: root)
        polishSoftBlueberryMossCrestMaterials(on: root)
    }

    private static func addFowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFowStems(on root: SCNNode) {
        if root.childNode(withName: "htFowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFowBees(on root: SCNNode) {
        if root.childNode(withName: "htFowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFowDew(on root: SCNNode) {
        if root.childNode(withName: "htFowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFowGrass(on root: SCNNode) {
        if root.childNode(withName: "htFowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFowStone(on root: SCNNode) {
        if root.childNode(withName: "htFowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFowSoil(on root: SCNNode) {
        if root.childNode(withName: "htFowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlueberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFowCloth(on root: SCNNode) {
        if root.childNode(withName: "htFowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlueberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFowBase(on root: SCNNode) {
        if root.childNode(withName: "htFowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlueberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFowShadow(on root: SCNNode) {
        if root.childNode(withName: "htFowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFowShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlueberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
