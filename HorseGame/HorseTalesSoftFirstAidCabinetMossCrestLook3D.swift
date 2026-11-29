import SceneKit
import UIKit

/// Soft HT SoftFirstAidCabinetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirstAidCabinetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBEBlooms(on: root)
        addEBEStems(on: root)
        addEBELeaves(on: root)
        addEBEBees(on: root)
        addEBEDew(on: root)
        addEBEGrass(on: root)
        addEBEButterfly(on: root)
        addEBEStone(on: root)
        addEBESoil(on: root)
        addEBECloth(on: root)
        addEBEBase(on: root)
        addEBEShadow(on: root)
        polishSoftFirstAidCabinetMossCrestMaterials(on: root)
    }

    private static func addEBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirstAidCabinetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBEStems(on root: SCNNode) {
        if root.childNode(withName: "htEBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirstAidCabinetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirstAidCabinetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBEBees(on root: SCNNode) {
        if root.childNode(withName: "htEBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirstAidCabinetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBEDew(on root: SCNNode) {
        if root.childNode(withName: "htEBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirstAidCabinetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirstAidCabinetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirstAidCabinetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBEStone(on root: SCNNode) {
        if root.childNode(withName: "htEBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirstAidCabinetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBESoil(on root: SCNNode) {
        if root.childNode(withName: "htEBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirstAidCabinetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBECloth(on root: SCNNode) {
        if root.childNode(withName: "htEBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirstAidCabinetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBEBase(on root: SCNNode) {
        if root.childNode(withName: "htEBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirstAidCabinetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirstAidCabinetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirstAidCabinetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
