import SceneKit
import UIKit

/// Soft HT SoftSunBorderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunBorderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQRBlooms(on: root)
        addAQRStems(on: root)
        addAQRLeaves(on: root)
        addAQRBees(on: root)
        addAQRDew(on: root)
        addAQRGrass(on: root)
        addAQRButterfly(on: root)
        addAQRStone(on: root)
        addAQRSoil(on: root)
        addAQRCloth(on: root)
        addAQRBase(on: root)
        addAQRShadow(on: root)
        polishSoftSunBorderMossCrestMaterials(on: root)
    }

    private static func addAQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunBorderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQRStems(on root: SCNNode) {
        if root.childNode(withName: "htAQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunBorderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunBorderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQRBees(on root: SCNNode) {
        if root.childNode(withName: "htAQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunBorderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQRDew(on root: SCNNode) {
        if root.childNode(withName: "htAQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunBorderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunBorderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunBorderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQRStone(on root: SCNNode) {
        if root.childNode(withName: "htAQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunBorderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunBorderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunBorderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQRBase(on root: SCNNode) {
        if root.childNode(withName: "htAQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunBorderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSunBorderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunBorderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
