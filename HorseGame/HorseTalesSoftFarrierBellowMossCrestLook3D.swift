import SceneKit
import UIKit

/// Soft HT SoftFarrierBellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMVBlooms(on: root)
        addHMVStems(on: root)
        addHMVLeaves(on: root)
        addHMVBees(on: root)
        addHMVDew(on: root)
        addHMVGrass(on: root)
        addHMVButterfly(on: root)
        addHMVStone(on: root)
        addHMVSoil(on: root)
        addHMVCloth(on: root)
        addHMVBase(on: root)
        addHMVShadow(on: root)
        polishSoftFarrierBellowMossCrestMaterials(on: root)
    }

    private static func addHMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMVStems(on root: SCNNode) {
        if root.childNode(withName: "htHMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMVBees(on root: SCNNode) {
        if root.childNode(withName: "htHMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMVDew(on root: SCNNode) {
        if root.childNode(withName: "htHMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMVStone(on root: SCNNode) {
        if root.childNode(withName: "htHMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMVBase(on root: SCNNode) {
        if root.childNode(withName: "htHMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
