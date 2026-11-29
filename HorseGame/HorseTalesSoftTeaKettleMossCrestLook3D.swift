import SceneKit
import UIKit

/// Soft HT SoftTeaKettleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaKettleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBeqBlooms(on: root)
        addBeqStems(on: root)
        addBeqLeaves(on: root)
        addBeqBees(on: root)
        addBeqDew(on: root)
        addBeqGrass(on: root)
        addBeqButterfly(on: root)
        addBeqStone(on: root)
        addBeqSoil(on: root)
        addBeqCloth(on: root)
        addBeqBase(on: root)
        addBeqShadow(on: root)
        polishSoftTeaKettleMossCrestMaterials(on: root)
    }

    private static func addBeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaKettleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeqStems(on root: SCNNode) {
        if root.childNode(withName: "htBeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaKettleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaKettleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBeqBees(on root: SCNNode) {
        if root.childNode(withName: "htBeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaKettleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeqDew(on root: SCNNode) {
        if root.childNode(withName: "htBeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaKettleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaKettleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaKettleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeqStone(on root: SCNNode) {
        if root.childNode(withName: "htBeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaKettleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaKettleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaKettleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeqBase(on root: SCNNode) {
        if root.childNode(withName: "htBeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaKettleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeaKettleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaKettleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
