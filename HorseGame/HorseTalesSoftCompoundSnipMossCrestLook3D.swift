import SceneKit
import UIKit

/// Soft HT SoftCompoundSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompoundSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVSBlooms(on: root)
        addEVSStems(on: root)
        addEVSLeaves(on: root)
        addEVSBees(on: root)
        addEVSDew(on: root)
        addEVSGrass(on: root)
        addEVSButterfly(on: root)
        addEVSStone(on: root)
        addEVSSoil(on: root)
        addEVSCloth(on: root)
        addEVSBase(on: root)
        addEVSShadow(on: root)
        polishSoftCompoundSnipMossCrestMaterials(on: root)
    }

    private static func addEVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompoundSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVSStems(on root: SCNNode) {
        if root.childNode(withName: "htEVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompoundSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompoundSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVSBees(on root: SCNNode) {
        if root.childNode(withName: "htEVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompoundSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVSDew(on root: SCNNode) {
        if root.childNode(withName: "htEVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompoundSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompoundSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompoundSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVSStone(on root: SCNNode) {
        if root.childNode(withName: "htEVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompoundSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompoundSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompoundSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVSBase(on root: SCNNode) {
        if root.childNode(withName: "htEVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompoundSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompoundSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompoundSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
