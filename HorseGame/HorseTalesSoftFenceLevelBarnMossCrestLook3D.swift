import SceneKit
import UIKit

/// Soft HT SoftFenceLevelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceLevelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWABlooms(on: root)
        addGWAStems(on: root)
        addGWALeaves(on: root)
        addGWABees(on: root)
        addGWADew(on: root)
        addGWAGrass(on: root)
        addGWAButterfly(on: root)
        addGWAStone(on: root)
        addGWASoil(on: root)
        addGWACloth(on: root)
        addGWABase(on: root)
        addGWAShadow(on: root)
        polishSoftFenceLevelBarnMossCrestMaterials(on: root)
    }

    private static func addGWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceLevelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWAStems(on root: SCNNode) {
        if root.childNode(withName: "htGWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceLevelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceLevelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWABees(on root: SCNNode) {
        if root.childNode(withName: "htGWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceLevelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWADew(on root: SCNNode) {
        if root.childNode(withName: "htGWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceLevelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceLevelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceLevelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWAStone(on root: SCNNode) {
        if root.childNode(withName: "htGWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceLevelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWASoil(on root: SCNNode) {
        if root.childNode(withName: "htGWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceLevelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWACloth(on root: SCNNode) {
        if root.childNode(withName: "htGWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceLevelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWABase(on root: SCNNode) {
        if root.childNode(withName: "htGWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceLevelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceLevelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceLevelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
