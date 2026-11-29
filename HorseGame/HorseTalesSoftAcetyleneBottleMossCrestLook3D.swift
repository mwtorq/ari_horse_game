import SceneKit
import UIKit

/// Soft HT SoftAcetyleneBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcetyleneBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXLBlooms(on: root)
        addEXLStems(on: root)
        addEXLLeaves(on: root)
        addEXLBees(on: root)
        addEXLDew(on: root)
        addEXLGrass(on: root)
        addEXLButterfly(on: root)
        addEXLStone(on: root)
        addEXLSoil(on: root)
        addEXLCloth(on: root)
        addEXLBase(on: root)
        addEXLShadow(on: root)
        polishSoftAcetyleneBottleMossCrestMaterials(on: root)
    }

    private static func addEXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcetyleneBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXLStems(on root: SCNNode) {
        if root.childNode(withName: "htEXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcetyleneBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcetyleneBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXLBees(on root: SCNNode) {
        if root.childNode(withName: "htEXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcetyleneBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXLDew(on root: SCNNode) {
        if root.childNode(withName: "htEXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcetyleneBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcetyleneBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcetyleneBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXLStone(on root: SCNNode) {
        if root.childNode(withName: "htEXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcetyleneBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAcetyleneBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAcetyleneBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXLBase(on root: SCNNode) {
        if root.childNode(withName: "htEXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAcetyleneBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAcetyleneBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcetyleneBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
