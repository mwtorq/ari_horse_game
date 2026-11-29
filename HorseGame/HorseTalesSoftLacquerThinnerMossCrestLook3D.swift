import SceneKit
import UIKit

/// Soft HT SoftLacquerThinnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLacquerThinnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIRBlooms(on: root)
        addDIRStems(on: root)
        addDIRLeaves(on: root)
        addDIRBees(on: root)
        addDIRDew(on: root)
        addDIRGrass(on: root)
        addDIRButterfly(on: root)
        addDIRStone(on: root)
        addDIRSoil(on: root)
        addDIRCloth(on: root)
        addDIRBase(on: root)
        addDIRShadow(on: root)
        polishSoftLacquerThinnerMossCrestMaterials(on: root)
    }

    private static func addDIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLacquerThinnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIRStems(on root: SCNNode) {
        if root.childNode(withName: "htDIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLacquerThinnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLacquerThinnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIRBees(on root: SCNNode) {
        if root.childNode(withName: "htDIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLacquerThinnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIRDew(on root: SCNNode) {
        if root.childNode(withName: "htDIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLacquerThinnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLacquerThinnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLacquerThinnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIRStone(on root: SCNNode) {
        if root.childNode(withName: "htDIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLacquerThinnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLacquerThinnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLacquerThinnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIRBase(on root: SCNNode) {
        if root.childNode(withName: "htDIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLacquerThinnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLacquerThinnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLacquerThinnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
