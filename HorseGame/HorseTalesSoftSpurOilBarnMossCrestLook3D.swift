import SceneKit
import UIKit

/// Soft HT SoftSpurOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBQBlooms(on: root)
        addIBQStems(on: root)
        addIBQLeaves(on: root)
        addIBQBees(on: root)
        addIBQDew(on: root)
        addIBQGrass(on: root)
        addIBQButterfly(on: root)
        addIBQStone(on: root)
        addIBQSoil(on: root)
        addIBQCloth(on: root)
        addIBQBase(on: root)
        addIBQShadow(on: root)
        polishSoftSpurOilBarnMossCrestMaterials(on: root)
    }

    private static func addIBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBQStems(on root: SCNNode) {
        if root.childNode(withName: "htIBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBQBees(on root: SCNNode) {
        if root.childNode(withName: "htIBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBQDew(on root: SCNNode) {
        if root.childNode(withName: "htIBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBQStone(on root: SCNNode) {
        if root.childNode(withName: "htIBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBQBase(on root: SCNNode) {
        if root.childNode(withName: "htIBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
