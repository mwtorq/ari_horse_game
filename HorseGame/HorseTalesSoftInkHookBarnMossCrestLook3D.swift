import SceneKit
import UIKit

/// Soft HT SoftInkHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLEBlooms(on: root)
        addJLEStems(on: root)
        addJLELeaves(on: root)
        addJLEBees(on: root)
        addJLEDew(on: root)
        addJLEGrass(on: root)
        addJLEButterfly(on: root)
        addJLEStone(on: root)
        addJLESoil(on: root)
        addJLECloth(on: root)
        addJLEBase(on: root)
        addJLEShadow(on: root)
        polishSoftInkHookBarnMossCrestMaterials(on: root)
    }

    private static func addJLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLEStems(on root: SCNNode) {
        if root.childNode(withName: "htJLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLEBees(on root: SCNNode) {
        if root.childNode(withName: "htJLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLEDew(on root: SCNNode) {
        if root.childNode(withName: "htJLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLEStone(on root: SCNNode) {
        if root.childNode(withName: "htJLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLESoil(on root: SCNNode) {
        if root.childNode(withName: "htJLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLECloth(on root: SCNNode) {
        if root.childNode(withName: "htJLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLEBase(on root: SCNNode) {
        if root.childNode(withName: "htJLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
