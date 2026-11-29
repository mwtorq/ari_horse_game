import SceneKit
import UIKit

/// Soft HT SoftTorchLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorchLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTorBlooms(on: root)
        addTorStems(on: root)
        addTorLeaves(on: root)
        addTorBees(on: root)
        addTorDew(on: root)
        addTorGrass(on: root)
        addTorButterfly(on: root)
        addTorStone(on: root)
        addTorSoil(on: root)
        addTorCloth(on: root)
        addTorBase(on: root)
        addTorShadow(on: root)
        polishSoftTorchLichenCrestMaterials(on: root)
    }

    private static func addTorBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTorBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorchLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTorStems(on root: SCNNode) {
        if root.childNode(withName: "htTorStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorchLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTorLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTorLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorchLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTorBees(on root: SCNNode) {
        if root.childNode(withName: "htTorBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorchLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTorDew(on root: SCNNode) {
        if root.childNode(withName: "htTorDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorchLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTorGrass(on root: SCNNode) {
        if root.childNode(withName: "htTorGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorchLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTorButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTorButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorchLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTorStone(on root: SCNNode) {
        if root.childNode(withName: "htTorStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorchLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTorSoil(on root: SCNNode) {
        if root.childNode(withName: "htTorSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTorchLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTorCloth(on root: SCNNode) {
        if root.childNode(withName: "htTorCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTorchLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTorBase(on root: SCNNode) {
        if root.childNode(withName: "htTorBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTorchLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTorShadow(on root: SCNNode) {
        if root.childNode(withName: "htTorShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTorShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTorchLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorchLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
