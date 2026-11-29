import SceneKit
import UIKit

/// Soft HT SoftGraterBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGraterBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVQBlooms(on: root)
        addDVQStems(on: root)
        addDVQLeaves(on: root)
        addDVQBees(on: root)
        addDVQDew(on: root)
        addDVQGrass(on: root)
        addDVQButterfly(on: root)
        addDVQStone(on: root)
        addDVQSoil(on: root)
        addDVQCloth(on: root)
        addDVQBase(on: root)
        addDVQShadow(on: root)
        polishSoftGraterBlockMossCrestMaterials(on: root)
    }

    private static func addDVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGraterBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVQStems(on root: SCNNode) {
        if root.childNode(withName: "htDVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGraterBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGraterBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVQBees(on root: SCNNode) {
        if root.childNode(withName: "htDVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGraterBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVQDew(on root: SCNNode) {
        if root.childNode(withName: "htDVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGraterBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGraterBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGraterBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVQStone(on root: SCNNode) {
        if root.childNode(withName: "htDVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGraterBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGraterBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGraterBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVQBase(on root: SCNNode) {
        if root.childNode(withName: "htDVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGraterBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGraterBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGraterBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
