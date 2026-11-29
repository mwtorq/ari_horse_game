import SceneKit
import UIKit

/// Soft HT SoftSledRunnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSledRunnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRyjBlooms(on: root)
        addRyjStems(on: root)
        addRyjLeaves(on: root)
        addRyjBees(on: root)
        addRyjDew(on: root)
        addRyjGrass(on: root)
        addRyjButterfly(on: root)
        addRyjStone(on: root)
        addRyjSoil(on: root)
        addRyjCloth(on: root)
        addRyjBase(on: root)
        addRyjShadow(on: root)
        polishSoftSledRunnerMossCrestMaterials(on: root)
    }

    private static func addRyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSledRunnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyjStems(on root: SCNNode) {
        if root.childNode(withName: "htRyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSledRunnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSledRunnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRyjBees(on root: SCNNode) {
        if root.childNode(withName: "htRyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSledRunnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyjDew(on root: SCNNode) {
        if root.childNode(withName: "htRyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSledRunnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htRyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSledRunnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSledRunnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyjStone(on root: SCNNode) {
        if root.childNode(withName: "htRyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSledRunnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htRyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSledRunnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htRyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSledRunnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyjBase(on root: SCNNode) {
        if root.childNode(withName: "htRyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSledRunnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htRyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSledRunnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSledRunnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
