import SceneKit
import UIKit

/// Soft HT SoftRoundPenSpeakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenSpeakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCIBlooms(on: root)
        addHCIStems(on: root)
        addHCILeaves(on: root)
        addHCIBees(on: root)
        addHCIDew(on: root)
        addHCIGrass(on: root)
        addHCIButterfly(on: root)
        addHCIStone(on: root)
        addHCISoil(on: root)
        addHCICloth(on: root)
        addHCIBase(on: root)
        addHCIShadow(on: root)
        polishSoftRoundPenSpeakerMossCrestMaterials(on: root)
    }

    private static func addHCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenSpeakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCIStems(on root: SCNNode) {
        if root.childNode(withName: "htHCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenSpeakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenSpeakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCIBees(on root: SCNNode) {
        if root.childNode(withName: "htHCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenSpeakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCIDew(on root: SCNNode) {
        if root.childNode(withName: "htHCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenSpeakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenSpeakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenSpeakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCIStone(on root: SCNNode) {
        if root.childNode(withName: "htHCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenSpeakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCISoil(on root: SCNNode) {
        if root.childNode(withName: "htHCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenSpeakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCICloth(on root: SCNNode) {
        if root.childNode(withName: "htHCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenSpeakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCIBase(on root: SCNNode) {
        if root.childNode(withName: "htHCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenSpeakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenSpeakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenSpeakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
