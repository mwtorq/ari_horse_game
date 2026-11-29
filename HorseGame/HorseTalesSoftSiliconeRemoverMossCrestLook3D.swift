import SceneKit
import UIKit

/// Soft HT SoftSiliconeRemoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiliconeRemoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOYBlooms(on: root)
        addEOYStems(on: root)
        addEOYLeaves(on: root)
        addEOYBees(on: root)
        addEOYDew(on: root)
        addEOYGrass(on: root)
        addEOYButterfly(on: root)
        addEOYStone(on: root)
        addEOYSoil(on: root)
        addEOYCloth(on: root)
        addEOYBase(on: root)
        addEOYShadow(on: root)
        polishSoftSiliconeRemoverMossCrestMaterials(on: root)
    }

    private static func addEOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiliconeRemoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOYStems(on root: SCNNode) {
        if root.childNode(withName: "htEOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiliconeRemoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiliconeRemoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOYBees(on root: SCNNode) {
        if root.childNode(withName: "htEOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiliconeRemoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOYDew(on root: SCNNode) {
        if root.childNode(withName: "htEOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiliconeRemoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiliconeRemoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiliconeRemoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOYStone(on root: SCNNode) {
        if root.childNode(withName: "htEOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiliconeRemoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSiliconeRemoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSiliconeRemoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOYBase(on root: SCNNode) {
        if root.childNode(withName: "htEOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSiliconeRemoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSiliconeRemoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiliconeRemoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
