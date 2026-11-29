import SceneKit
import UIKit

/// Soft HT SoftFellfieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFellfieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFkwBlooms(on: root)
        addFkwStems(on: root)
        addFkwLeaves(on: root)
        addFkwBees(on: root)
        addFkwDew(on: root)
        addFkwGrass(on: root)
        addFkwButterfly(on: root)
        addFkwStone(on: root)
        addFkwSoil(on: root)
        addFkwCloth(on: root)
        addFkwBase(on: root)
        addFkwShadow(on: root)
        polishSoftFellfieldMossCrestMaterials(on: root)
    }

    private static func addFkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFellfieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkwStems(on root: SCNNode) {
        if root.childNode(withName: "htFkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFellfieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFellfieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFkwBees(on root: SCNNode) {
        if root.childNode(withName: "htFkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFellfieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkwDew(on root: SCNNode) {
        if root.childNode(withName: "htFkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFellfieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFellfieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFellfieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkwStone(on root: SCNNode) {
        if root.childNode(withName: "htFkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFellfieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellfieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellfieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkwBase(on root: SCNNode) {
        if root.childNode(withName: "htFkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellfieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellfieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFellfieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
