import SceneKit
import UIKit

/// Soft HT SoftArchangelPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArchangelPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOYBlooms(on: root)
        addBOYStems(on: root)
        addBOYLeaves(on: root)
        addBOYBees(on: root)
        addBOYDew(on: root)
        addBOYGrass(on: root)
        addBOYButterfly(on: root)
        addBOYStone(on: root)
        addBOYSoil(on: root)
        addBOYCloth(on: root)
        addBOYBase(on: root)
        addBOYShadow(on: root)
        polishSoftArchangelPigeonMossCrestMaterials(on: root)
    }

    private static func addBOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softArchangelPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOYStems(on root: SCNNode) {
        if root.childNode(withName: "htBOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softArchangelPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softArchangelPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOYBees(on root: SCNNode) {
        if root.childNode(withName: "htBOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softArchangelPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOYDew(on root: SCNNode) {
        if root.childNode(withName: "htBOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softArchangelPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softArchangelPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softArchangelPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOYStone(on root: SCNNode) {
        if root.childNode(withName: "htBOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softArchangelPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchangelPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchangelPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOYBase(on root: SCNNode) {
        if root.childNode(withName: "htBOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchangelPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOYShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArchangelPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArchangelPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
