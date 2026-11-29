import SceneKit
import UIKit

/// Soft HT SoftHayloftNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTVBlooms(on: root)
        addGTVStems(on: root)
        addGTVLeaves(on: root)
        addGTVBees(on: root)
        addGTVDew(on: root)
        addGTVGrass(on: root)
        addGTVButterfly(on: root)
        addGTVStone(on: root)
        addGTVSoil(on: root)
        addGTVCloth(on: root)
        addGTVBase(on: root)
        addGTVShadow(on: root)
        polishSoftHayloftNestMossCrestMaterials(on: root)
    }

    private static func addGTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTVStems(on root: SCNNode) {
        if root.childNode(withName: "htGTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTVBees(on root: SCNNode) {
        if root.childNode(withName: "htGTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTVDew(on root: SCNNode) {
        if root.childNode(withName: "htGTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTVStone(on root: SCNNode) {
        if root.childNode(withName: "htGTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTVBase(on root: SCNNode) {
        if root.childNode(withName: "htGTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
