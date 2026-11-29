import SceneKit
import UIKit

/// Soft HT SoftMedicatedPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedicatedPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIEBlooms(on: root)
        addCIEStems(on: root)
        addCIELeaves(on: root)
        addCIEBees(on: root)
        addCIEDew(on: root)
        addCIEGrass(on: root)
        addCIEButterfly(on: root)
        addCIEStone(on: root)
        addCIESoil(on: root)
        addCIECloth(on: root)
        addCIEBase(on: root)
        addCIEShadow(on: root)
        polishSoftMedicatedPadMossCrestMaterials(on: root)
    }

    private static func addCIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedicatedPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIEStems(on root: SCNNode) {
        if root.childNode(withName: "htCIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedicatedPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedicatedPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIEBees(on root: SCNNode) {
        if root.childNode(withName: "htCIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedicatedPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIEDew(on root: SCNNode) {
        if root.childNode(withName: "htCIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedicatedPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedicatedPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedicatedPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIEStone(on root: SCNNode) {
        if root.childNode(withName: "htCIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedicatedPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIESoil(on root: SCNNode) {
        if root.childNode(withName: "htCIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedicatedPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIECloth(on root: SCNNode) {
        if root.childNode(withName: "htCIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedicatedPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIEBase(on root: SCNNode) {
        if root.childNode(withName: "htCIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedicatedPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedicatedPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedicatedPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
