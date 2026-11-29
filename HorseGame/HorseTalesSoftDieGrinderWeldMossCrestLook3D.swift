import SceneKit
import UIKit

/// Soft HT SoftDieGrinderWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDieGrinderWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKVBlooms(on: root)
        addEKVStems(on: root)
        addEKVLeaves(on: root)
        addEKVBees(on: root)
        addEKVDew(on: root)
        addEKVGrass(on: root)
        addEKVButterfly(on: root)
        addEKVStone(on: root)
        addEKVSoil(on: root)
        addEKVCloth(on: root)
        addEKVBase(on: root)
        addEKVShadow(on: root)
        polishSoftDieGrinderWeldMossCrestMaterials(on: root)
    }

    private static func addEKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDieGrinderWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKVStems(on root: SCNNode) {
        if root.childNode(withName: "htEKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDieGrinderWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDieGrinderWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKVBees(on root: SCNNode) {
        if root.childNode(withName: "htEKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDieGrinderWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKVDew(on root: SCNNode) {
        if root.childNode(withName: "htEKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDieGrinderWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDieGrinderWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDieGrinderWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKVStone(on root: SCNNode) {
        if root.childNode(withName: "htEKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDieGrinderWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDieGrinderWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDieGrinderWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKVBase(on root: SCNNode) {
        if root.childNode(withName: "htEKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDieGrinderWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDieGrinderWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDieGrinderWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
