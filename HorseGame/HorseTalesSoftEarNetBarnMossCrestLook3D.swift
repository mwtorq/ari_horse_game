import SceneKit
import UIKit

/// Soft HT SoftEarNetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarNetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGQBlooms(on: root)
        addFGQStems(on: root)
        addFGQLeaves(on: root)
        addFGQBees(on: root)
        addFGQDew(on: root)
        addFGQGrass(on: root)
        addFGQButterfly(on: root)
        addFGQStone(on: root)
        addFGQSoil(on: root)
        addFGQCloth(on: root)
        addFGQBase(on: root)
        addFGQShadow(on: root)
        polishSoftEarNetBarnMossCrestMaterials(on: root)
    }

    private static func addFGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarNetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGQStems(on root: SCNNode) {
        if root.childNode(withName: "htFGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarNetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarNetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGQBees(on root: SCNNode) {
        if root.childNode(withName: "htFGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarNetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGQDew(on root: SCNNode) {
        if root.childNode(withName: "htFGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarNetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarNetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarNetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGQStone(on root: SCNNode) {
        if root.childNode(withName: "htFGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarNetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEarNetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEarNetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGQBase(on root: SCNNode) {
        if root.childNode(withName: "htFGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEarNetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEarNetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarNetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
