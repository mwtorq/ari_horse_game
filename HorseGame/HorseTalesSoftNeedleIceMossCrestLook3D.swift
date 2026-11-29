import SceneKit
import UIKit

/// Soft HT SoftNeedleIceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleIceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEamBlooms(on: root)
        addEamStems(on: root)
        addEamLeaves(on: root)
        addEamBees(on: root)
        addEamDew(on: root)
        addEamGrass(on: root)
        addEamButterfly(on: root)
        addEamStone(on: root)
        addEamSoil(on: root)
        addEamCloth(on: root)
        addEamBase(on: root)
        addEamShadow(on: root)
        polishSoftNeedleIceMossCrestMaterials(on: root)
    }

    private static func addEamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleIceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEamStems(on root: SCNNode) {
        if root.childNode(withName: "htEamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleIceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleIceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEamBees(on root: SCNNode) {
        if root.childNode(withName: "htEamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleIceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEamDew(on root: SCNNode) {
        if root.childNode(withName: "htEamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleIceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEamGrass(on root: SCNNode) {
        if root.childNode(withName: "htEamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleIceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleIceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEamStone(on root: SCNNode) {
        if root.childNode(withName: "htEamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleIceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEamSoil(on root: SCNNode) {
        if root.childNode(withName: "htEamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleIceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEamCloth(on root: SCNNode) {
        if root.childNode(withName: "htEamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleIceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEamBase(on root: SCNNode) {
        if root.childNode(withName: "htEamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleIceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEamShadow(on root: SCNNode) {
        if root.childNode(withName: "htEamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEamShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleIceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleIceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
