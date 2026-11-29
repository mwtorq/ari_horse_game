import SceneKit
import UIKit

/// Soft HT SoftBarnAisleMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnAisleMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOQBlooms(on: root)
        addGOQStems(on: root)
        addGOQLeaves(on: root)
        addGOQBees(on: root)
        addGOQDew(on: root)
        addGOQGrass(on: root)
        addGOQButterfly(on: root)
        addGOQStone(on: root)
        addGOQSoil(on: root)
        addGOQCloth(on: root)
        addGOQBase(on: root)
        addGOQShadow(on: root)
        polishSoftBarnAisleMatMossCrestMaterials(on: root)
    }

    private static func addGOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnAisleMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOQStems(on root: SCNNode) {
        if root.childNode(withName: "htGOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnAisleMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnAisleMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOQBees(on root: SCNNode) {
        if root.childNode(withName: "htGOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnAisleMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOQDew(on root: SCNNode) {
        if root.childNode(withName: "htGOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnAisleMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnAisleMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnAisleMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOQStone(on root: SCNNode) {
        if root.childNode(withName: "htGOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnAisleMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOQBase(on root: SCNNode) {
        if root.childNode(withName: "htGOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnAisleMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
