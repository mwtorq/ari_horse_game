import SceneKit
import UIKit

/// Soft HT SoftDasuquinHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDasuquinHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFENBlooms(on: root)
        addFENStems(on: root)
        addFENLeaves(on: root)
        addFENBees(on: root)
        addFENDew(on: root)
        addFENGrass(on: root)
        addFENButterfly(on: root)
        addFENStone(on: root)
        addFENSoil(on: root)
        addFENCloth(on: root)
        addFENBase(on: root)
        addFENShadow(on: root)
        polishSoftDasuquinHoofMossCrestMaterials(on: root)
    }

    private static func addFENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDasuquinHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFENStems(on root: SCNNode) {
        if root.childNode(withName: "htFENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDasuquinHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDasuquinHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFENBees(on root: SCNNode) {
        if root.childNode(withName: "htFENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDasuquinHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFENDew(on root: SCNNode) {
        if root.childNode(withName: "htFENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDasuquinHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFENGrass(on root: SCNNode) {
        if root.childNode(withName: "htFENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDasuquinHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDasuquinHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFENStone(on root: SCNNode) {
        if root.childNode(withName: "htFENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDasuquinHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFENSoil(on root: SCNNode) {
        if root.childNode(withName: "htFENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDasuquinHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFENCloth(on root: SCNNode) {
        if root.childNode(withName: "htFENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDasuquinHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFENBase(on root: SCNNode) {
        if root.childNode(withName: "htFENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDasuquinHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFENShadow(on root: SCNNode) {
        if root.childNode(withName: "htFENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFENShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDasuquinHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDasuquinHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
