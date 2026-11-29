import SceneKit
import UIKit

/// Soft HT SoftBogbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBogbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRpiBlooms(on: root)
        addRpiStems(on: root)
        addRpiLeaves(on: root)
        addRpiBees(on: root)
        addRpiDew(on: root)
        addRpiGrass(on: root)
        addRpiButterfly(on: root)
        addRpiStone(on: root)
        addRpiSoil(on: root)
        addRpiCloth(on: root)
        addRpiBase(on: root)
        addRpiShadow(on: root)
        polishSoftBogbankMossCrestMaterials(on: root)
    }

    private static func addRpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBogbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpiStems(on root: SCNNode) {
        if root.childNode(withName: "htRpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBogbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBogbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRpiBees(on root: SCNNode) {
        if root.childNode(withName: "htRpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBogbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpiDew(on root: SCNNode) {
        if root.childNode(withName: "htRpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBogbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBogbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBogbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpiStone(on root: SCNNode) {
        if root.childNode(withName: "htRpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBogbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpiBase(on root: SCNNode) {
        if root.childNode(withName: "htRpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBogbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
