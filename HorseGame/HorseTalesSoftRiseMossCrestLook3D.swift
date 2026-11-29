import SceneKit
import UIKit

/// Soft HT SoftRiseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbiBlooms(on: root)
        addAbiStems(on: root)
        addAbiLeaves(on: root)
        addAbiBees(on: root)
        addAbiDew(on: root)
        addAbiGrass(on: root)
        addAbiButterfly(on: root)
        addAbiStone(on: root)
        addAbiSoil(on: root)
        addAbiCloth(on: root)
        addAbiBase(on: root)
        addAbiShadow(on: root)
        polishSoftRiseMossCrestMaterials(on: root)
    }

    private static func addAbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbiStems(on root: SCNNode) {
        if root.childNode(withName: "htAbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbiBees(on root: SCNNode) {
        if root.childNode(withName: "htAbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbiDew(on root: SCNNode) {
        if root.childNode(withName: "htAbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbiStone(on root: SCNNode) {
        if root.childNode(withName: "htAbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbiBase(on root: SCNNode) {
        if root.childNode(withName: "htAbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
