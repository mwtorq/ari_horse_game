import SceneKit
import UIKit

/// Soft HT SoftFarrierStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNQBlooms(on: root)
        addHNQStems(on: root)
        addHNQLeaves(on: root)
        addHNQBees(on: root)
        addHNQDew(on: root)
        addHNQGrass(on: root)
        addHNQButterfly(on: root)
        addHNQStone(on: root)
        addHNQSoil(on: root)
        addHNQCloth(on: root)
        addHNQBase(on: root)
        addHNQShadow(on: root)
        polishSoftFarrierStampMossCrestMaterials(on: root)
    }

    private static func addHNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNQStems(on root: SCNNode) {
        if root.childNode(withName: "htHNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNQBees(on root: SCNNode) {
        if root.childNode(withName: "htHNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNQDew(on root: SCNNode) {
        if root.childNode(withName: "htHNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNQStone(on root: SCNNode) {
        if root.childNode(withName: "htHNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNQBase(on root: SCNNode) {
        if root.childNode(withName: "htHNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
