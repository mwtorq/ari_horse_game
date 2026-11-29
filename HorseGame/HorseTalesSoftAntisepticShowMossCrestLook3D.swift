import SceneKit
import UIKit

/// Soft HT SoftAntisepticShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntisepticShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBABlooms(on: root)
        addGBAStems(on: root)
        addGBALeaves(on: root)
        addGBABees(on: root)
        addGBADew(on: root)
        addGBAGrass(on: root)
        addGBAButterfly(on: root)
        addGBAStone(on: root)
        addGBASoil(on: root)
        addGBACloth(on: root)
        addGBABase(on: root)
        addGBAShadow(on: root)
        polishSoftAntisepticShowMossCrestMaterials(on: root)
    }

    private static func addGBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntisepticShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBAStems(on root: SCNNode) {
        if root.childNode(withName: "htGBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntisepticShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntisepticShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBABees(on root: SCNNode) {
        if root.childNode(withName: "htGBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntisepticShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBADew(on root: SCNNode) {
        if root.childNode(withName: "htGBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntisepticShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntisepticShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntisepticShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBAStone(on root: SCNNode) {
        if root.childNode(withName: "htGBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntisepticShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBASoil(on root: SCNNode) {
        if root.childNode(withName: "htGBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAntisepticShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBACloth(on root: SCNNode) {
        if root.childNode(withName: "htGBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAntisepticShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBABase(on root: SCNNode) {
        if root.childNode(withName: "htGBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAntisepticShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAntisepticShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntisepticShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
