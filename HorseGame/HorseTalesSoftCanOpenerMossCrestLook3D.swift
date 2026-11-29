import SceneKit
import UIKit

/// Soft HT SoftCanOpenerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanOpenerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVSBlooms(on: root)
        addDVSStems(on: root)
        addDVSLeaves(on: root)
        addDVSBees(on: root)
        addDVSDew(on: root)
        addDVSGrass(on: root)
        addDVSButterfly(on: root)
        addDVSStone(on: root)
        addDVSSoil(on: root)
        addDVSCloth(on: root)
        addDVSBase(on: root)
        addDVSShadow(on: root)
        polishSoftCanOpenerMossCrestMaterials(on: root)
    }

    private static func addDVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanOpenerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVSStems(on root: SCNNode) {
        if root.childNode(withName: "htDVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanOpenerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanOpenerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVSBees(on root: SCNNode) {
        if root.childNode(withName: "htDVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanOpenerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVSDew(on root: SCNNode) {
        if root.childNode(withName: "htDVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanOpenerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanOpenerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanOpenerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVSStone(on root: SCNNode) {
        if root.childNode(withName: "htDVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanOpenerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanOpenerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanOpenerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVSBase(on root: SCNNode) {
        if root.childNode(withName: "htDVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanOpenerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCanOpenerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanOpenerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
