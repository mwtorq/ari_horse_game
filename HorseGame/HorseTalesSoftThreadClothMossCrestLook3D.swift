import SceneKit
import UIKit

/// Soft HT SoftThreadClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYVBlooms(on: root)
        addJYVStems(on: root)
        addJYVLeaves(on: root)
        addJYVBees(on: root)
        addJYVDew(on: root)
        addJYVGrass(on: root)
        addJYVButterfly(on: root)
        addJYVStone(on: root)
        addJYVSoil(on: root)
        addJYVCloth(on: root)
        addJYVBase(on: root)
        addJYVShadow(on: root)
        polishSoftThreadClothMossCrestMaterials(on: root)
    }

    private static func addJYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYVStems(on root: SCNNode) {
        if root.childNode(withName: "htJYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYVBees(on root: SCNNode) {
        if root.childNode(withName: "htJYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYVDew(on root: SCNNode) {
        if root.childNode(withName: "htJYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYVStone(on root: SCNNode) {
        if root.childNode(withName: "htJYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYVBase(on root: SCNNode) {
        if root.childNode(withName: "htJYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
