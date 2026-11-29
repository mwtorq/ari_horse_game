import SceneKit
import UIKit

/// Soft HT SoftCaliperPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaliperPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQPBlooms(on: root)
        addEQPStems(on: root)
        addEQPLeaves(on: root)
        addEQPBees(on: root)
        addEQPDew(on: root)
        addEQPGrass(on: root)
        addEQPButterfly(on: root)
        addEQPStone(on: root)
        addEQPSoil(on: root)
        addEQPCloth(on: root)
        addEQPBase(on: root)
        addEQPShadow(on: root)
        polishSoftCaliperPaintMossCrestMaterials(on: root)
    }

    private static func addEQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaliperPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQPStems(on root: SCNNode) {
        if root.childNode(withName: "htEQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaliperPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaliperPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQPBees(on root: SCNNode) {
        if root.childNode(withName: "htEQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaliperPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQPDew(on root: SCNNode) {
        if root.childNode(withName: "htEQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaliperPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaliperPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaliperPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQPStone(on root: SCNNode) {
        if root.childNode(withName: "htEQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaliperPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQPBase(on root: SCNNode) {
        if root.childNode(withName: "htEQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCaliperPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaliperPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
