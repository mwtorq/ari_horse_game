import SceneKit
import UIKit

/// Soft HT SoftAnthoditeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnthoditeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNgyBlooms(on: root)
        addNgyStems(on: root)
        addNgyLeaves(on: root)
        addNgyBees(on: root)
        addNgyDew(on: root)
        addNgyGrass(on: root)
        addNgyButterfly(on: root)
        addNgyStone(on: root)
        addNgySoil(on: root)
        addNgyCloth(on: root)
        addNgyBase(on: root)
        addNgyShadow(on: root)
        polishSoftAnthoditeMossCrestMaterials(on: root)
    }

    private static func addNgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnthoditeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgyStems(on root: SCNNode) {
        if root.childNode(withName: "htNgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnthoditeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnthoditeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNgyBees(on root: SCNNode) {
        if root.childNode(withName: "htNgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnthoditeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgyDew(on root: SCNNode) {
        if root.childNode(withName: "htNgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnthoditeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htNgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnthoditeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnthoditeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgyStone(on root: SCNNode) {
        if root.childNode(withName: "htNgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnthoditeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNgySoil(on root: SCNNode) {
        if root.childNode(withName: "htNgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAnthoditeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htNgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAnthoditeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgyBase(on root: SCNNode) {
        if root.childNode(withName: "htNgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAnthoditeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htNgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAnthoditeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnthoditeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
