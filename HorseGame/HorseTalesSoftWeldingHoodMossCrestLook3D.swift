import SceneKit
import UIKit

/// Soft HT SoftWeldingHoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingHoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHOBlooms(on: root)
        addEHOStems(on: root)
        addEHOLeaves(on: root)
        addEHOBees(on: root)
        addEHODew(on: root)
        addEHOGrass(on: root)
        addEHOButterfly(on: root)
        addEHOStone(on: root)
        addEHOSoil(on: root)
        addEHOCloth(on: root)
        addEHOBase(on: root)
        addEHOShadow(on: root)
        polishSoftWeldingHoodMossCrestMaterials(on: root)
    }

    private static func addEHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingHoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHOStems(on root: SCNNode) {
        if root.childNode(withName: "htEHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingHoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingHoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHOBees(on root: SCNNode) {
        if root.childNode(withName: "htEHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingHoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHODew(on root: SCNNode) {
        if root.childNode(withName: "htEHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingHoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingHoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingHoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHOStone(on root: SCNNode) {
        if root.childNode(withName: "htEHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingHoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeldingHoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeldingHoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHOBase(on root: SCNNode) {
        if root.childNode(withName: "htEHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeldingHoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWeldingHoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingHoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
