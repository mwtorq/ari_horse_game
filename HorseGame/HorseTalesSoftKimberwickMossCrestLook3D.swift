import SceneKit
import UIKit

/// Soft HT SoftKimberwickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKimberwickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWRBlooms(on: root)
        addAWRStems(on: root)
        addAWRLeaves(on: root)
        addAWRBees(on: root)
        addAWRDew(on: root)
        addAWRGrass(on: root)
        addAWRButterfly(on: root)
        addAWRStone(on: root)
        addAWRSoil(on: root)
        addAWRCloth(on: root)
        addAWRBase(on: root)
        addAWRShadow(on: root)
        polishSoftKimberwickMossCrestMaterials(on: root)
    }

    private static func addAWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKimberwickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWRStems(on root: SCNNode) {
        if root.childNode(withName: "htAWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKimberwickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKimberwickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWRBees(on root: SCNNode) {
        if root.childNode(withName: "htAWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKimberwickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWRDew(on root: SCNNode) {
        if root.childNode(withName: "htAWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKimberwickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKimberwickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKimberwickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWRStone(on root: SCNNode) {
        if root.childNode(withName: "htAWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKimberwickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberwickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberwickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWRBase(on root: SCNNode) {
        if root.childNode(withName: "htAWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberwickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberwickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKimberwickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
