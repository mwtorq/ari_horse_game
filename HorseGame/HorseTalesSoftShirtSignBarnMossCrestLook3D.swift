import SceneKit
import UIKit

/// Soft HT SoftShirtSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKQBlooms(on: root)
        addIKQStems(on: root)
        addIKQLeaves(on: root)
        addIKQBees(on: root)
        addIKQDew(on: root)
        addIKQGrass(on: root)
        addIKQButterfly(on: root)
        addIKQStone(on: root)
        addIKQSoil(on: root)
        addIKQCloth(on: root)
        addIKQBase(on: root)
        addIKQShadow(on: root)
        polishSoftShirtSignBarnMossCrestMaterials(on: root)
    }

    private static func addIKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKQStems(on root: SCNNode) {
        if root.childNode(withName: "htIKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKQBees(on root: SCNNode) {
        if root.childNode(withName: "htIKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKQDew(on root: SCNNode) {
        if root.childNode(withName: "htIKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKQStone(on root: SCNNode) {
        if root.childNode(withName: "htIKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKQBase(on root: SCNNode) {
        if root.childNode(withName: "htIKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
