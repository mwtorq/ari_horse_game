import SceneKit
import UIKit

/// Soft HT SoftLonganRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLonganRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMRBlooms(on: root)
        addAMRStems(on: root)
        addAMRLeaves(on: root)
        addAMRBees(on: root)
        addAMRDew(on: root)
        addAMRGrass(on: root)
        addAMRButterfly(on: root)
        addAMRStone(on: root)
        addAMRSoil(on: root)
        addAMRCloth(on: root)
        addAMRBase(on: root)
        addAMRShadow(on: root)
        polishSoftLonganRowMossCrestMaterials(on: root)
    }

    private static func addAMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLonganRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMRStems(on root: SCNNode) {
        if root.childNode(withName: "htAMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLonganRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLonganRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMRBees(on root: SCNNode) {
        if root.childNode(withName: "htAMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLonganRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMRDew(on root: SCNNode) {
        if root.childNode(withName: "htAMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLonganRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLonganRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLonganRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMRStone(on root: SCNNode) {
        if root.childNode(withName: "htAMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLonganRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonganRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonganRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMRBase(on root: SCNNode) {
        if root.childNode(withName: "htAMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonganRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonganRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLonganRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
