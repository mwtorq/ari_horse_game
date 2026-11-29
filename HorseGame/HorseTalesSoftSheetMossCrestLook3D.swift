import SceneKit
import UIKit

/// Soft HT SoftSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShfBlooms(on: root)
        addShfStems(on: root)
        addShfLeaves(on: root)
        addShfBees(on: root)
        addShfDew(on: root)
        addShfGrass(on: root)
        addShfButterfly(on: root)
        addShfStone(on: root)
        addShfSoil(on: root)
        addShfCloth(on: root)
        addShfBase(on: root)
        addShfShadow(on: root)
        polishSoftSheetMossCrestMaterials(on: root)
    }

    private static func addShfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShfStems(on root: SCNNode) {
        if root.childNode(withName: "htShfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShfBees(on root: SCNNode) {
        if root.childNode(withName: "htShfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShfDew(on root: SCNNode) {
        if root.childNode(withName: "htShfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShfGrass(on root: SCNNode) {
        if root.childNode(withName: "htShfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShfStone(on root: SCNNode) {
        if root.childNode(withName: "htShfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShfSoil(on root: SCNNode) {
        if root.childNode(withName: "htShfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShfCloth(on root: SCNNode) {
        if root.childNode(withName: "htShfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShfBase(on root: SCNNode) {
        if root.childNode(withName: "htShfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShfShadow(on root: SCNNode) {
        if root.childNode(withName: "htShfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
