import SceneKit
import UIKit

/// Soft HT SoftEggBarBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggBarBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFPBlooms(on: root)
        addCFPStems(on: root)
        addCFPLeaves(on: root)
        addCFPBees(on: root)
        addCFPDew(on: root)
        addCFPGrass(on: root)
        addCFPButterfly(on: root)
        addCFPStone(on: root)
        addCFPSoil(on: root)
        addCFPCloth(on: root)
        addCFPBase(on: root)
        addCFPShadow(on: root)
        polishSoftEggBarBlankMossCrestMaterials(on: root)
    }

    private static func addCFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggBarBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFPStems(on root: SCNNode) {
        if root.childNode(withName: "htCFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggBarBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggBarBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFPBees(on root: SCNNode) {
        if root.childNode(withName: "htCFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggBarBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFPDew(on root: SCNNode) {
        if root.childNode(withName: "htCFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggBarBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggBarBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggBarBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFPStone(on root: SCNNode) {
        if root.childNode(withName: "htCFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggBarBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggBarBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggBarBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFPBase(on root: SCNNode) {
        if root.childNode(withName: "htCFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggBarBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEggBarBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggBarBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
