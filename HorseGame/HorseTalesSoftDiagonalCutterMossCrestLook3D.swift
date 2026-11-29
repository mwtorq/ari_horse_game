import SceneKit
import UIKit

/// Soft HT SoftDiagonalCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiagonalCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWPBlooms(on: root)
        addCWPStems(on: root)
        addCWPLeaves(on: root)
        addCWPBees(on: root)
        addCWPDew(on: root)
        addCWPGrass(on: root)
        addCWPButterfly(on: root)
        addCWPStone(on: root)
        addCWPSoil(on: root)
        addCWPCloth(on: root)
        addCWPBase(on: root)
        addCWPShadow(on: root)
        polishSoftDiagonalCutterMossCrestMaterials(on: root)
    }

    private static func addCWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiagonalCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWPStems(on root: SCNNode) {
        if root.childNode(withName: "htCWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiagonalCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiagonalCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWPBees(on root: SCNNode) {
        if root.childNode(withName: "htCWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiagonalCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWPDew(on root: SCNNode) {
        if root.childNode(withName: "htCWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiagonalCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiagonalCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiagonalCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWPStone(on root: SCNNode) {
        if root.childNode(withName: "htCWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiagonalCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWPBase(on root: SCNNode) {
        if root.childNode(withName: "htCWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiagonalCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
