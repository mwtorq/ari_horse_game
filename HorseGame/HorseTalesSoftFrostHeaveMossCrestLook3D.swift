import SceneKit
import UIKit

/// Soft HT SoftFrostHeaveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostHeaveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDamBlooms(on: root)
        addDamStems(on: root)
        addDamLeaves(on: root)
        addDamBees(on: root)
        addDamDew(on: root)
        addDamGrass(on: root)
        addDamButterfly(on: root)
        addDamStone(on: root)
        addDamSoil(on: root)
        addDamCloth(on: root)
        addDamBase(on: root)
        addDamShadow(on: root)
        polishSoftFrostHeaveMossCrestMaterials(on: root)
    }

    private static func addDamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostHeaveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDamStems(on root: SCNNode) {
        if root.childNode(withName: "htDamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostHeaveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostHeaveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDamBees(on root: SCNNode) {
        if root.childNode(withName: "htDamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostHeaveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDamDew(on root: SCNNode) {
        if root.childNode(withName: "htDamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostHeaveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDamGrass(on root: SCNNode) {
        if root.childNode(withName: "htDamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostHeaveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostHeaveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDamStone(on root: SCNNode) {
        if root.childNode(withName: "htDamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostHeaveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDamSoil(on root: SCNNode) {
        if root.childNode(withName: "htDamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostHeaveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDamCloth(on root: SCNNode) {
        if root.childNode(withName: "htDamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostHeaveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDamBase(on root: SCNNode) {
        if root.childNode(withName: "htDamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostHeaveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDamShadow(on root: SCNNode) {
        if root.childNode(withName: "htDamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDamShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostHeaveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostHeaveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
