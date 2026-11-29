import SceneKit
import UIKit

/// Soft HT SoftCupHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCOBlooms(on: root)
        addJCOStems(on: root)
        addJCOLeaves(on: root)
        addJCOBees(on: root)
        addJCODew(on: root)
        addJCOGrass(on: root)
        addJCOButterfly(on: root)
        addJCOStone(on: root)
        addJCOSoil(on: root)
        addJCOCloth(on: root)
        addJCOBase(on: root)
        addJCOShadow(on: root)
        polishSoftCupHookBarnMossCrestMaterials(on: root)
    }

    private static func addJCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCOStems(on root: SCNNode) {
        if root.childNode(withName: "htJCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCOBees(on root: SCNNode) {
        if root.childNode(withName: "htJCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCODew(on root: SCNNode) {
        if root.childNode(withName: "htJCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCOStone(on root: SCNNode) {
        if root.childNode(withName: "htJCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCOBase(on root: SCNNode) {
        if root.childNode(withName: "htJCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
