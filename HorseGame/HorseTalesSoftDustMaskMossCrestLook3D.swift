import SceneKit
import UIKit

/// Soft HT SoftDustMaskMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDustMaskMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXPBlooms(on: root)
        addCXPStems(on: root)
        addCXPLeaves(on: root)
        addCXPBees(on: root)
        addCXPDew(on: root)
        addCXPGrass(on: root)
        addCXPButterfly(on: root)
        addCXPStone(on: root)
        addCXPSoil(on: root)
        addCXPCloth(on: root)
        addCXPBase(on: root)
        addCXPShadow(on: root)
        polishSoftDustMaskMossCrestMaterials(on: root)
    }

    private static func addCXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDustMaskMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXPStems(on root: SCNNode) {
        if root.childNode(withName: "htCXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDustMaskMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDustMaskMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXPBees(on root: SCNNode) {
        if root.childNode(withName: "htCXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDustMaskMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXPDew(on root: SCNNode) {
        if root.childNode(withName: "htCXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDustMaskMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDustMaskMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDustMaskMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXPStone(on root: SCNNode) {
        if root.childNode(withName: "htCXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDustMaskMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDustMaskMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDustMaskMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXPBase(on root: SCNNode) {
        if root.childNode(withName: "htCXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDustMaskMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDustMaskMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDustMaskMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
