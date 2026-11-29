import SceneKit
import UIKit

/// Soft HT SoftJumpFlagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpFlagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEPBlooms(on: root)
        addHEPStems(on: root)
        addHEPLeaves(on: root)
        addHEPBees(on: root)
        addHEPDew(on: root)
        addHEPGrass(on: root)
        addHEPButterfly(on: root)
        addHEPStone(on: root)
        addHEPSoil(on: root)
        addHEPCloth(on: root)
        addHEPBase(on: root)
        addHEPShadow(on: root)
        polishSoftJumpFlagBarnMossCrestMaterials(on: root)
    }

    private static func addHEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpFlagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEPStems(on root: SCNNode) {
        if root.childNode(withName: "htHEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpFlagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpFlagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEPBees(on root: SCNNode) {
        if root.childNode(withName: "htHEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpFlagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEPDew(on root: SCNNode) {
        if root.childNode(withName: "htHEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpFlagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpFlagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpFlagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEPStone(on root: SCNNode) {
        if root.childNode(withName: "htHEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpFlagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpFlagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpFlagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEPBase(on root: SCNNode) {
        if root.childNode(withName: "htHEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpFlagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpFlagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpFlagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
