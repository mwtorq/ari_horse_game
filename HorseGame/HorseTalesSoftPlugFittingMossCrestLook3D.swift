import SceneKit
import UIKit

/// Soft HT SoftPlugFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlugFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSPBlooms(on: root)
        addCSPStems(on: root)
        addCSPLeaves(on: root)
        addCSPBees(on: root)
        addCSPDew(on: root)
        addCSPGrass(on: root)
        addCSPButterfly(on: root)
        addCSPStone(on: root)
        addCSPSoil(on: root)
        addCSPCloth(on: root)
        addCSPBase(on: root)
        addCSPShadow(on: root)
        polishSoftPlugFittingMossCrestMaterials(on: root)
    }

    private static func addCSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlugFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSPStems(on root: SCNNode) {
        if root.childNode(withName: "htCSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlugFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlugFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSPBees(on root: SCNNode) {
        if root.childNode(withName: "htCSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlugFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSPDew(on root: SCNNode) {
        if root.childNode(withName: "htCSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlugFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlugFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlugFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSPStone(on root: SCNNode) {
        if root.childNode(withName: "htCSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlugFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlugFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlugFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSPBase(on root: SCNNode) {
        if root.childNode(withName: "htCSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlugFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlugFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlugFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
