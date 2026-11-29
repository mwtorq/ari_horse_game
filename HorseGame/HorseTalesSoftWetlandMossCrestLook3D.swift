import SceneKit
import UIKit

/// Soft HT SoftWetlandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWetlandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTpiBlooms(on: root)
        addTpiStems(on: root)
        addTpiLeaves(on: root)
        addTpiBees(on: root)
        addTpiDew(on: root)
        addTpiGrass(on: root)
        addTpiButterfly(on: root)
        addTpiStone(on: root)
        addTpiSoil(on: root)
        addTpiCloth(on: root)
        addTpiBase(on: root)
        addTpiShadow(on: root)
        polishSoftWetlandMossCrestMaterials(on: root)
    }

    private static func addTpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWetlandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpiStems(on root: SCNNode) {
        if root.childNode(withName: "htTpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWetlandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWetlandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTpiBees(on root: SCNNode) {
        if root.childNode(withName: "htTpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWetlandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpiDew(on root: SCNNode) {
        if root.childNode(withName: "htTpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWetlandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWetlandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWetlandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpiStone(on root: SCNNode) {
        if root.childNode(withName: "htTpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWetlandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetlandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetlandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpiBase(on root: SCNNode) {
        if root.childNode(withName: "htTpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetlandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetlandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWetlandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
