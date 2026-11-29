import SceneKit
import UIKit

/// Soft HT SoftThreadPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZQBlooms(on: root)
        addJZQStems(on: root)
        addJZQLeaves(on: root)
        addJZQBees(on: root)
        addJZQDew(on: root)
        addJZQGrass(on: root)
        addJZQButterfly(on: root)
        addJZQStone(on: root)
        addJZQSoil(on: root)
        addJZQCloth(on: root)
        addJZQBase(on: root)
        addJZQShadow(on: root)
        polishSoftThreadPinBarnMossCrestMaterials(on: root)
    }

    private static func addJZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZQStems(on root: SCNNode) {
        if root.childNode(withName: "htJZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZQBees(on root: SCNNode) {
        if root.childNode(withName: "htJZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZQDew(on root: SCNNode) {
        if root.childNode(withName: "htJZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZQStone(on root: SCNNode) {
        if root.childNode(withName: "htJZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZQBase(on root: SCNNode) {
        if root.childNode(withName: "htJZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
