import SceneKit
import UIKit

/// Soft HT SoftSolarLanternBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolarLanternBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVSBlooms(on: root)
        addFVSStems(on: root)
        addFVSLeaves(on: root)
        addFVSBees(on: root)
        addFVSDew(on: root)
        addFVSGrass(on: root)
        addFVSButterfly(on: root)
        addFVSStone(on: root)
        addFVSSoil(on: root)
        addFVSCloth(on: root)
        addFVSBase(on: root)
        addFVSShadow(on: root)
        polishSoftSolarLanternBarnMossCrestMaterials(on: root)
    }

    private static func addFVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolarLanternBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVSStems(on root: SCNNode) {
        if root.childNode(withName: "htFVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolarLanternBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolarLanternBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVSBees(on root: SCNNode) {
        if root.childNode(withName: "htFVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolarLanternBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVSDew(on root: SCNNode) {
        if root.childNode(withName: "htFVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolarLanternBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolarLanternBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolarLanternBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVSStone(on root: SCNNode) {
        if root.childNode(withName: "htFVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolarLanternBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSolarLanternBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSolarLanternBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVSBase(on root: SCNNode) {
        if root.childNode(withName: "htFVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSolarLanternBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSolarLanternBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolarLanternBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
