import SceneKit
import UIKit

/// Soft HT SoftPyroxeneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPyroxeneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmwBlooms(on: root)
        addJmwStems(on: root)
        addJmwLeaves(on: root)
        addJmwBees(on: root)
        addJmwDew(on: root)
        addJmwGrass(on: root)
        addJmwButterfly(on: root)
        addJmwStone(on: root)
        addJmwSoil(on: root)
        addJmwCloth(on: root)
        addJmwBase(on: root)
        addJmwShadow(on: root)
        polishSoftPyroxeneMossCrestMaterials(on: root)
    }

    private static func addJmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPyroxeneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmwStems(on root: SCNNode) {
        if root.childNode(withName: "htJmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPyroxeneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPyroxeneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmwBees(on root: SCNNode) {
        if root.childNode(withName: "htJmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPyroxeneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmwDew(on root: SCNNode) {
        if root.childNode(withName: "htJmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPyroxeneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPyroxeneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPyroxeneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmwStone(on root: SCNNode) {
        if root.childNode(withName: "htJmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPyroxeneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPyroxeneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPyroxeneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmwBase(on root: SCNNode) {
        if root.childNode(withName: "htJmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPyroxeneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPyroxeneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPyroxeneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
