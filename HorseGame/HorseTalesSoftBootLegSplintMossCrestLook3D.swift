import SceneKit
import UIKit

/// Soft HT SoftBootLegSplintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegSplintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSWBlooms(on: root)
        addHSWStems(on: root)
        addHSWLeaves(on: root)
        addHSWBees(on: root)
        addHSWDew(on: root)
        addHSWGrass(on: root)
        addHSWButterfly(on: root)
        addHSWStone(on: root)
        addHSWSoil(on: root)
        addHSWCloth(on: root)
        addHSWBase(on: root)
        addHSWShadow(on: root)
        polishSoftBootLegSplintMossCrestMaterials(on: root)
    }

    private static func addHSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegSplintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSWStems(on root: SCNNode) {
        if root.childNode(withName: "htHSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegSplintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegSplintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSWBees(on root: SCNNode) {
        if root.childNode(withName: "htHSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegSplintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSWDew(on root: SCNNode) {
        if root.childNode(withName: "htHSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegSplintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegSplintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegSplintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSWStone(on root: SCNNode) {
        if root.childNode(withName: "htHSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegSplintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegSplintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegSplintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSWBase(on root: SCNNode) {
        if root.childNode(withName: "htHSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegSplintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegSplintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegSplintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
