import SceneKit
import UIKit

/// Soft HT SoftCoreLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYJBlooms(on: root)
        addJYJStems(on: root)
        addJYJLeaves(on: root)
        addJYJBees(on: root)
        addJYJDew(on: root)
        addJYJGrass(on: root)
        addJYJButterfly(on: root)
        addJYJStone(on: root)
        addJYJSoil(on: root)
        addJYJCloth(on: root)
        addJYJBase(on: root)
        addJYJShadow(on: root)
        polishSoftCoreLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYJStems(on root: SCNNode) {
        if root.childNode(withName: "htJYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYJBees(on root: SCNNode) {
        if root.childNode(withName: "htJYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYJDew(on root: SCNNode) {
        if root.childNode(withName: "htJYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYJStone(on root: SCNNode) {
        if root.childNode(withName: "htJYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYJBase(on root: SCNNode) {
        if root.childNode(withName: "htJYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
