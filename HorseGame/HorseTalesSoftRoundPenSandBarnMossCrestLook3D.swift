import SceneKit
import UIKit

/// Soft HT SoftRoundPenSandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenSandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCPBlooms(on: root)
        addHCPStems(on: root)
        addHCPLeaves(on: root)
        addHCPBees(on: root)
        addHCPDew(on: root)
        addHCPGrass(on: root)
        addHCPButterfly(on: root)
        addHCPStone(on: root)
        addHCPSoil(on: root)
        addHCPCloth(on: root)
        addHCPBase(on: root)
        addHCPShadow(on: root)
        polishSoftRoundPenSandBarnMossCrestMaterials(on: root)
    }

    private static func addHCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenSandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCPStems(on root: SCNNode) {
        if root.childNode(withName: "htHCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenSandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenSandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCPBees(on root: SCNNode) {
        if root.childNode(withName: "htHCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenSandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCPDew(on root: SCNNode) {
        if root.childNode(withName: "htHCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenSandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenSandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenSandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCPStone(on root: SCNNode) {
        if root.childNode(withName: "htHCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenSandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenSandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenSandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCPBase(on root: SCNNode) {
        if root.childNode(withName: "htHCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenSandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenSandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenSandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
