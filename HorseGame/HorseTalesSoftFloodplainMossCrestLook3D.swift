import SceneKit
import UIKit

/// Soft HT SoftFloodplainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloodplainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUpiBlooms(on: root)
        addUpiStems(on: root)
        addUpiLeaves(on: root)
        addUpiBees(on: root)
        addUpiDew(on: root)
        addUpiGrass(on: root)
        addUpiButterfly(on: root)
        addUpiStone(on: root)
        addUpiSoil(on: root)
        addUpiCloth(on: root)
        addUpiBase(on: root)
        addUpiShadow(on: root)
        polishSoftFloodplainMossCrestMaterials(on: root)
    }

    private static func addUpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloodplainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpiStems(on root: SCNNode) {
        if root.childNode(withName: "htUpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloodplainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloodplainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUpiBees(on root: SCNNode) {
        if root.childNode(withName: "htUpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloodplainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpiDew(on root: SCNNode) {
        if root.childNode(withName: "htUpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloodplainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloodplainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloodplainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpiStone(on root: SCNNode) {
        if root.childNode(withName: "htUpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloodplainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloodplainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloodplainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpiBase(on root: SCNNode) {
        if root.childNode(withName: "htUpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloodplainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloodplainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloodplainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
