import SceneKit
import UIKit

/// Soft HT SoftGeumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIteBlooms(on: root)
        addIteStems(on: root)
        addIteLeaves(on: root)
        addIteBees(on: root)
        addIteDew(on: root)
        addIteGrass(on: root)
        addIteButterfly(on: root)
        addIteStone(on: root)
        addIteSoil(on: root)
        addIteCloth(on: root)
        addIteBase(on: root)
        addIteShadow(on: root)
        polishSoftGeumMossCrestMaterials(on: root)
    }

    private static func addIteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIteStems(on root: SCNNode) {
        if root.childNode(withName: "htIteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIteBees(on root: SCNNode) {
        if root.childNode(withName: "htIteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIteDew(on root: SCNNode) {
        if root.childNode(withName: "htIteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIteGrass(on root: SCNNode) {
        if root.childNode(withName: "htIteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIteStone(on root: SCNNode) {
        if root.childNode(withName: "htIteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIteSoil(on root: SCNNode) {
        if root.childNode(withName: "htIteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIteCloth(on root: SCNNode) {
        if root.childNode(withName: "htIteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIteBase(on root: SCNNode) {
        if root.childNode(withName: "htIteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIteShadow(on root: SCNNode) {
        if root.childNode(withName: "htIteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIteShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGeumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
