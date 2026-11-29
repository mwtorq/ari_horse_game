import SceneKit
import UIKit

/// Soft HT SoftGirthHumaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthHumaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVNBlooms(on: root)
        addHVNStems(on: root)
        addHVNLeaves(on: root)
        addHVNBees(on: root)
        addHVNDew(on: root)
        addHVNGrass(on: root)
        addHVNButterfly(on: root)
        addHVNStone(on: root)
        addHVNSoil(on: root)
        addHVNCloth(on: root)
        addHVNBase(on: root)
        addHVNShadow(on: root)
        polishSoftGirthHumaneMossCrestMaterials(on: root)
    }

    private static func addHVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthHumaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVNStems(on root: SCNNode) {
        if root.childNode(withName: "htHVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthHumaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthHumaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVNBees(on root: SCNNode) {
        if root.childNode(withName: "htHVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthHumaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVNDew(on root: SCNNode) {
        if root.childNode(withName: "htHVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthHumaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthHumaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthHumaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVNStone(on root: SCNNode) {
        if root.childNode(withName: "htHVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthHumaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthHumaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthHumaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVNBase(on root: SCNNode) {
        if root.childNode(withName: "htHVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthHumaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthHumaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthHumaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
