import SceneKit
import UIKit

/// Soft HT SoftLamproiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLamproiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTwkBlooms(on: root)
        addTwkStems(on: root)
        addTwkLeaves(on: root)
        addTwkBees(on: root)
        addTwkDew(on: root)
        addTwkGrass(on: root)
        addTwkButterfly(on: root)
        addTwkStone(on: root)
        addTwkSoil(on: root)
        addTwkCloth(on: root)
        addTwkBase(on: root)
        addTwkShadow(on: root)
        polishSoftLamproiteMossCrestMaterials(on: root)
    }

    private static func addTwkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTwkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLamproiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwkStems(on root: SCNNode) {
        if root.childNode(withName: "htTwkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLamproiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTwkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLamproiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTwkBees(on root: SCNNode) {
        if root.childNode(withName: "htTwkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLamproiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwkDew(on root: SCNNode) {
        if root.childNode(withName: "htTwkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLamproiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTwkGrass(on root: SCNNode) {
        if root.childNode(withName: "htTwkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLamproiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTwkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTwkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLamproiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwkStone(on root: SCNNode) {
        if root.childNode(withName: "htTwkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLamproiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwkSoil(on root: SCNNode) {
        if root.childNode(withName: "htTwkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLamproiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwkCloth(on root: SCNNode) {
        if root.childNode(withName: "htTwkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLamproiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwkBase(on root: SCNNode) {
        if root.childNode(withName: "htTwkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLamproiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwkShadow(on root: SCNNode) {
        if root.childNode(withName: "htTwkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLamproiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLamproiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
