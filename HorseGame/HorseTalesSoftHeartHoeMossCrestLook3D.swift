import SceneKit
import UIKit

/// Soft HT SoftHeartHoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeartHoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMLBlooms(on: root)
        addDMLStems(on: root)
        addDMLLeaves(on: root)
        addDMLBees(on: root)
        addDMLDew(on: root)
        addDMLGrass(on: root)
        addDMLButterfly(on: root)
        addDMLStone(on: root)
        addDMLSoil(on: root)
        addDMLCloth(on: root)
        addDMLBase(on: root)
        addDMLShadow(on: root)
        polishSoftHeartHoeMossCrestMaterials(on: root)
    }

    private static func addDMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeartHoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMLStems(on root: SCNNode) {
        if root.childNode(withName: "htDMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeartHoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeartHoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMLBees(on root: SCNNode) {
        if root.childNode(withName: "htDMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeartHoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMLDew(on root: SCNNode) {
        if root.childNode(withName: "htDMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeartHoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeartHoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeartHoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMLStone(on root: SCNNode) {
        if root.childNode(withName: "htDMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeartHoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHeartHoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHeartHoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMLBase(on root: SCNNode) {
        if root.childNode(withName: "htDMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHeartHoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHeartHoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeartHoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
