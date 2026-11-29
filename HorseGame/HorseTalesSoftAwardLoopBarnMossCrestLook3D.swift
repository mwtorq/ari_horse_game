import SceneKit
import UIKit

/// Soft HT SoftAwardLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAZBlooms(on: root)
        addJAZStems(on: root)
        addJAZLeaves(on: root)
        addJAZBees(on: root)
        addJAZDew(on: root)
        addJAZGrass(on: root)
        addJAZButterfly(on: root)
        addJAZStone(on: root)
        addJAZSoil(on: root)
        addJAZCloth(on: root)
        addJAZBase(on: root)
        addJAZShadow(on: root)
        polishSoftAwardLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAZStems(on root: SCNNode) {
        if root.childNode(withName: "htJAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAZBees(on root: SCNNode) {
        if root.childNode(withName: "htJAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAZDew(on root: SCNNode) {
        if root.childNode(withName: "htJAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAZStone(on root: SCNNode) {
        if root.childNode(withName: "htJAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAZBase(on root: SCNNode) {
        if root.childNode(withName: "htJAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
