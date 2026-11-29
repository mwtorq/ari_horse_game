import SceneKit
import UIKit

/// Soft HT SoftRiffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNimBlooms(on: root)
        addNimStems(on: root)
        addNimLeaves(on: root)
        addNimBees(on: root)
        addNimDew(on: root)
        addNimGrass(on: root)
        addNimButterfly(on: root)
        addNimStone(on: root)
        addNimSoil(on: root)
        addNimCloth(on: root)
        addNimBase(on: root)
        addNimShadow(on: root)
        polishSoftRiffleMossCrestMaterials(on: root)
    }

    private static func addNimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNimStems(on root: SCNNode) {
        if root.childNode(withName: "htNimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNimBees(on root: SCNNode) {
        if root.childNode(withName: "htNimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNimDew(on root: SCNNode) {
        if root.childNode(withName: "htNimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNimGrass(on root: SCNNode) {
        if root.childNode(withName: "htNimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNimStone(on root: SCNNode) {
        if root.childNode(withName: "htNimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNimSoil(on root: SCNNode) {
        if root.childNode(withName: "htNimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNimCloth(on root: SCNNode) {
        if root.childNode(withName: "htNimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNimBase(on root: SCNNode) {
        if root.childNode(withName: "htNimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNimShadow(on root: SCNNode) {
        if root.childNode(withName: "htNimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNimShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
