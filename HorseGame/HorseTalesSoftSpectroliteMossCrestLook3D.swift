import SceneKit
import UIKit

/// Soft HT SoftSpectroliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpectroliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNiaBlooms(on: root)
        addNiaStems(on: root)
        addNiaLeaves(on: root)
        addNiaBees(on: root)
        addNiaDew(on: root)
        addNiaGrass(on: root)
        addNiaButterfly(on: root)
        addNiaStone(on: root)
        addNiaSoil(on: root)
        addNiaCloth(on: root)
        addNiaBase(on: root)
        addNiaShadow(on: root)
        polishSoftSpectroliteMossCrestMaterials(on: root)
    }

    private static func addNiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpectroliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiaStems(on root: SCNNode) {
        if root.childNode(withName: "htNiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpectroliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpectroliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNiaBees(on root: SCNNode) {
        if root.childNode(withName: "htNiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpectroliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiaDew(on root: SCNNode) {
        if root.childNode(withName: "htNiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpectroliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpectroliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpectroliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiaStone(on root: SCNNode) {
        if root.childNode(withName: "htNiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpectroliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpectroliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpectroliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiaBase(on root: SCNNode) {
        if root.childNode(withName: "htNiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpectroliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpectroliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpectroliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
