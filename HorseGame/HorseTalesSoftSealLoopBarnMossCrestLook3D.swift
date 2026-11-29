import SceneKit
import UIKit

/// Soft HT SoftSealLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKVBlooms(on: root)
        addJKVStems(on: root)
        addJKVLeaves(on: root)
        addJKVBees(on: root)
        addJKVDew(on: root)
        addJKVGrass(on: root)
        addJKVButterfly(on: root)
        addJKVStone(on: root)
        addJKVSoil(on: root)
        addJKVCloth(on: root)
        addJKVBase(on: root)
        addJKVShadow(on: root)
        polishSoftSealLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKVStems(on root: SCNNode) {
        if root.childNode(withName: "htJKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKVBees(on root: SCNNode) {
        if root.childNode(withName: "htJKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKVDew(on root: SCNNode) {
        if root.childNode(withName: "htJKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKVStone(on root: SCNNode) {
        if root.childNode(withName: "htJKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKVBase(on root: SCNNode) {
        if root.childNode(withName: "htJKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
