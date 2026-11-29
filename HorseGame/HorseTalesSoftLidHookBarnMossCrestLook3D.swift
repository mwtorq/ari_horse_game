import SceneKit
import UIKit

/// Soft HT SoftLidHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZYBlooms(on: root)
        addJZYStems(on: root)
        addJZYLeaves(on: root)
        addJZYBees(on: root)
        addJZYDew(on: root)
        addJZYGrass(on: root)
        addJZYButterfly(on: root)
        addJZYStone(on: root)
        addJZYSoil(on: root)
        addJZYCloth(on: root)
        addJZYBase(on: root)
        addJZYShadow(on: root)
        polishSoftLidHookBarnMossCrestMaterials(on: root)
    }

    private static func addJZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZYStems(on root: SCNNode) {
        if root.childNode(withName: "htJZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZYBees(on root: SCNNode) {
        if root.childNode(withName: "htJZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZYDew(on root: SCNNode) {
        if root.childNode(withName: "htJZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZYStone(on root: SCNNode) {
        if root.childNode(withName: "htJZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZYBase(on root: SCNNode) {
        if root.childNode(withName: "htJZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
