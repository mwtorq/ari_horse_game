import SceneKit
import UIKit

/// Soft HT SoftChampionSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBPBlooms(on: root)
        addJBPStems(on: root)
        addJBPLeaves(on: root)
        addJBPBees(on: root)
        addJBPDew(on: root)
        addJBPGrass(on: root)
        addJBPButterfly(on: root)
        addJBPStone(on: root)
        addJBPSoil(on: root)
        addJBPCloth(on: root)
        addJBPBase(on: root)
        addJBPShadow(on: root)
        polishSoftChampionSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBPStems(on root: SCNNode) {
        if root.childNode(withName: "htJBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBPBees(on root: SCNNode) {
        if root.childNode(withName: "htJBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBPDew(on root: SCNNode) {
        if root.childNode(withName: "htJBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBPStone(on root: SCNNode) {
        if root.childNode(withName: "htJBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBPBase(on root: SCNNode) {
        if root.childNode(withName: "htJBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
