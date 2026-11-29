import SceneKit
import UIKit

/// Soft HT SoftBrickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTnwBlooms(on: root)
        addTnwStems(on: root)
        addTnwLeaves(on: root)
        addTnwBees(on: root)
        addTnwDew(on: root)
        addTnwGrass(on: root)
        addTnwButterfly(on: root)
        addTnwStone(on: root)
        addTnwSoil(on: root)
        addTnwCloth(on: root)
        addTnwBase(on: root)
        addTnwShadow(on: root)
        polishSoftBrickMossCrestMaterials(on: root)
    }

    private static func addTnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnwStems(on root: SCNNode) {
        if root.childNode(withName: "htTnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnwBees(on root: SCNNode) {
        if root.childNode(withName: "htTnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnwDew(on root: SCNNode) {
        if root.childNode(withName: "htTnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnwStone(on root: SCNNode) {
        if root.childNode(withName: "htTnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnwBase(on root: SCNNode) {
        if root.childNode(withName: "htTnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBrickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
