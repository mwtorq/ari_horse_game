import SceneKit
import UIKit

/// Soft HT SoftCavalloTrekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavalloTrekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHPBlooms(on: root)
        addCHPStems(on: root)
        addCHPLeaves(on: root)
        addCHPBees(on: root)
        addCHPDew(on: root)
        addCHPGrass(on: root)
        addCHPButterfly(on: root)
        addCHPStone(on: root)
        addCHPSoil(on: root)
        addCHPCloth(on: root)
        addCHPBase(on: root)
        addCHPShadow(on: root)
        polishSoftCavalloTrekMossCrestMaterials(on: root)
    }

    private static func addCHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavalloTrekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHPStems(on root: SCNNode) {
        if root.childNode(withName: "htCHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavalloTrekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavalloTrekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHPBees(on root: SCNNode) {
        if root.childNode(withName: "htCHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavalloTrekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHPDew(on root: SCNNode) {
        if root.childNode(withName: "htCHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavalloTrekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavalloTrekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavalloTrekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHPStone(on root: SCNNode) {
        if root.childNode(withName: "htCHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavalloTrekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloTrekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloTrekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHPBase(on root: SCNNode) {
        if root.childNode(withName: "htCHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloTrekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloTrekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavalloTrekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
