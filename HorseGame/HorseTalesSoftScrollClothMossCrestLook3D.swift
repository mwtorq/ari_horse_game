import SceneKit
import UIKit

/// Soft HT SoftScrollClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIVBlooms(on: root)
        addJIVStems(on: root)
        addJIVLeaves(on: root)
        addJIVBees(on: root)
        addJIVDew(on: root)
        addJIVGrass(on: root)
        addJIVButterfly(on: root)
        addJIVStone(on: root)
        addJIVSoil(on: root)
        addJIVCloth(on: root)
        addJIVBase(on: root)
        addJIVShadow(on: root)
        polishSoftScrollClothMossCrestMaterials(on: root)
    }

    private static func addJIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIVStems(on root: SCNNode) {
        if root.childNode(withName: "htJIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIVBees(on root: SCNNode) {
        if root.childNode(withName: "htJIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIVDew(on root: SCNNode) {
        if root.childNode(withName: "htJIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIVStone(on root: SCNNode) {
        if root.childNode(withName: "htJIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIVBase(on root: SCNNode) {
        if root.childNode(withName: "htJIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
