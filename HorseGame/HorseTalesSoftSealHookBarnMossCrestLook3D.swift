import SceneKit
import UIKit

/// Soft HT SoftSealHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJYBlooms(on: root)
        addJJYStems(on: root)
        addJJYLeaves(on: root)
        addJJYBees(on: root)
        addJJYDew(on: root)
        addJJYGrass(on: root)
        addJJYButterfly(on: root)
        addJJYStone(on: root)
        addJJYSoil(on: root)
        addJJYCloth(on: root)
        addJJYBase(on: root)
        addJJYShadow(on: root)
        polishSoftSealHookBarnMossCrestMaterials(on: root)
    }

    private static func addJJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJYStems(on root: SCNNode) {
        if root.childNode(withName: "htJJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJYBees(on root: SCNNode) {
        if root.childNode(withName: "htJJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJYDew(on root: SCNNode) {
        if root.childNode(withName: "htJJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJYStone(on root: SCNNode) {
        if root.childNode(withName: "htJJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJYBase(on root: SCNNode) {
        if root.childNode(withName: "htJJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
