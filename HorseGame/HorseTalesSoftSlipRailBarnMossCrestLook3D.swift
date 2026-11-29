import SceneKit
import UIKit

/// Soft HT SoftSlipRailBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlipRailBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXBBlooms(on: root)
        addFXBStems(on: root)
        addFXBLeaves(on: root)
        addFXBBees(on: root)
        addFXBDew(on: root)
        addFXBGrass(on: root)
        addFXBButterfly(on: root)
        addFXBStone(on: root)
        addFXBSoil(on: root)
        addFXBCloth(on: root)
        addFXBBase(on: root)
        addFXBShadow(on: root)
        polishSoftSlipRailBarnMossCrestMaterials(on: root)
    }

    private static func addFXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlipRailBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXBStems(on root: SCNNode) {
        if root.childNode(withName: "htFXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlipRailBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlipRailBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXBBees(on root: SCNNode) {
        if root.childNode(withName: "htFXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlipRailBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXBDew(on root: SCNNode) {
        if root.childNode(withName: "htFXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlipRailBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlipRailBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlipRailBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXBStone(on root: SCNNode) {
        if root.childNode(withName: "htFXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlipRailBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlipRailBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlipRailBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXBBase(on root: SCNNode) {
        if root.childNode(withName: "htFXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlipRailBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlipRailBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlipRailBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
