import SceneKit
import UIKit

/// Soft HT SoftCitronellaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCitronellaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGRBlooms(on: root)
        addAGRStems(on: root)
        addAGRLeaves(on: root)
        addAGRBees(on: root)
        addAGRDew(on: root)
        addAGRGrass(on: root)
        addAGRButterfly(on: root)
        addAGRStone(on: root)
        addAGRSoil(on: root)
        addAGRCloth(on: root)
        addAGRBase(on: root)
        addAGRShadow(on: root)
        polishSoftCitronellaRowMossCrestMaterials(on: root)
    }

    private static func addAGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCitronellaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGRStems(on root: SCNNode) {
        if root.childNode(withName: "htAGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCitronellaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCitronellaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGRBees(on root: SCNNode) {
        if root.childNode(withName: "htAGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCitronellaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGRDew(on root: SCNNode) {
        if root.childNode(withName: "htAGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCitronellaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCitronellaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCitronellaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGRStone(on root: SCNNode) {
        if root.childNode(withName: "htAGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCitronellaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCitronellaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCitronellaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGRBase(on root: SCNNode) {
        if root.childNode(withName: "htAGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCitronellaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCitronellaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCitronellaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
