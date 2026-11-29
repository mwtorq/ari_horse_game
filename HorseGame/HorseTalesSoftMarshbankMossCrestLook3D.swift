import SceneKit
import UIKit

/// Soft HT SoftMarshbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQpiBlooms(on: root)
        addQpiStems(on: root)
        addQpiLeaves(on: root)
        addQpiBees(on: root)
        addQpiDew(on: root)
        addQpiGrass(on: root)
        addQpiButterfly(on: root)
        addQpiStone(on: root)
        addQpiSoil(on: root)
        addQpiCloth(on: root)
        addQpiBase(on: root)
        addQpiShadow(on: root)
        polishSoftMarshbankMossCrestMaterials(on: root)
    }

    private static func addQpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpiStems(on root: SCNNode) {
        if root.childNode(withName: "htQpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQpiBees(on root: SCNNode) {
        if root.childNode(withName: "htQpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpiDew(on root: SCNNode) {
        if root.childNode(withName: "htQpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpiStone(on root: SCNNode) {
        if root.childNode(withName: "htQpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpiBase(on root: SCNNode) {
        if root.childNode(withName: "htQpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
