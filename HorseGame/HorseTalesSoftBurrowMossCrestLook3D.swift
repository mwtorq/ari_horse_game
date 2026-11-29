import SceneKit
import UIKit

/// Soft HT SoftBurrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTeiBlooms(on: root)
        addTeiStems(on: root)
        addTeiLeaves(on: root)
        addTeiBees(on: root)
        addTeiDew(on: root)
        addTeiGrass(on: root)
        addTeiButterfly(on: root)
        addTeiStone(on: root)
        addTeiSoil(on: root)
        addTeiCloth(on: root)
        addTeiBase(on: root)
        addTeiShadow(on: root)
        polishSoftBurrowMossCrestMaterials(on: root)
    }

    private static func addTeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeiStems(on root: SCNNode) {
        if root.childNode(withName: "htTeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTeiBees(on root: SCNNode) {
        if root.childNode(withName: "htTeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeiDew(on root: SCNNode) {
        if root.childNode(withName: "htTeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTeiStone(on root: SCNNode) {
        if root.childNode(withName: "htTeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeiBase(on root: SCNNode) {
        if root.childNode(withName: "htTeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBurrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
