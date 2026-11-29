import SceneKit
import UIKit

/// Soft HT SoftWaterfordMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterfordMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXABlooms(on: root)
        addAXAStems(on: root)
        addAXALeaves(on: root)
        addAXABees(on: root)
        addAXADew(on: root)
        addAXAGrass(on: root)
        addAXAButterfly(on: root)
        addAXAStone(on: root)
        addAXASoil(on: root)
        addAXACloth(on: root)
        addAXABase(on: root)
        addAXAShadow(on: root)
        polishSoftWaterfordMossCrestMaterials(on: root)
    }

    private static func addAXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterfordMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXAStems(on root: SCNNode) {
        if root.childNode(withName: "htAXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterfordMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterfordMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXABees(on root: SCNNode) {
        if root.childNode(withName: "htAXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterfordMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXADew(on root: SCNNode) {
        if root.childNode(withName: "htAXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterfordMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterfordMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterfordMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXAStone(on root: SCNNode) {
        if root.childNode(withName: "htAXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterfordMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXASoil(on root: SCNNode) {
        if root.childNode(withName: "htAXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterfordMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXACloth(on root: SCNNode) {
        if root.childNode(withName: "htAXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterfordMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXABase(on root: SCNNode) {
        if root.childNode(withName: "htAXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterfordMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterfordMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterfordMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
