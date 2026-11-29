import SceneKit
import UIKit

/// Soft HT SoftBlanketSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQPBlooms(on: root)
        addHQPStems(on: root)
        addHQPLeaves(on: root)
        addHQPBees(on: root)
        addHQPDew(on: root)
        addHQPGrass(on: root)
        addHQPButterfly(on: root)
        addHQPStone(on: root)
        addHQPSoil(on: root)
        addHQPCloth(on: root)
        addHQPBase(on: root)
        addHQPShadow(on: root)
        polishSoftBlanketSheetMossCrestMaterials(on: root)
    }

    private static func addHQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQPStems(on root: SCNNode) {
        if root.childNode(withName: "htHQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQPBees(on root: SCNNode) {
        if root.childNode(withName: "htHQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQPDew(on root: SCNNode) {
        if root.childNode(withName: "htHQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQPStone(on root: SCNNode) {
        if root.childNode(withName: "htHQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQPBase(on root: SCNNode) {
        if root.childNode(withName: "htHQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
