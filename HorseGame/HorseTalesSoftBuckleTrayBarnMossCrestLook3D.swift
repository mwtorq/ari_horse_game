import SceneKit
import UIKit

/// Soft HT SoftBuckleTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPQBlooms(on: root)
        addKPQStems(on: root)
        addKPQLeaves(on: root)
        addKPQBees(on: root)
        addKPQDew(on: root)
        addKPQGrass(on: root)
        addKPQButterfly(on: root)
        addKPQStone(on: root)
        addKPQSoil(on: root)
        addKPQCloth(on: root)
        addKPQBase(on: root)
        addKPQShadow(on: root)
        polishSoftBuckleTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPQStems(on root: SCNNode) {
        if root.childNode(withName: "htKPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPQBees(on root: SCNNode) {
        if root.childNode(withName: "htKPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPQDew(on root: SCNNode) {
        if root.childNode(withName: "htKPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPQStone(on root: SCNNode) {
        if root.childNode(withName: "htKPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPQBase(on root: SCNNode) {
        if root.childNode(withName: "htKPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
