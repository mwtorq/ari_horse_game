import SceneKit
import UIKit

/// Soft HT SoftWashLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWauBlooms(on: root)
        addWauStems(on: root)
        addWauLeaves(on: root)
        addWauBees(on: root)
        addWauDew(on: root)
        addWauGrass(on: root)
        addWauButterfly(on: root)
        addWauStone(on: root)
        addWauSoil(on: root)
        addWauCloth(on: root)
        addWauBase(on: root)
        addWauShadow(on: root)
        polishSoftWashLichenCrestMaterials(on: root)
    }

    private static func addWauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWauStems(on root: SCNNode) {
        if root.childNode(withName: "htWauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWauBees(on root: SCNNode) {
        if root.childNode(withName: "htWauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWauDew(on root: SCNNode) {
        if root.childNode(withName: "htWauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWauGrass(on root: SCNNode) {
        if root.childNode(withName: "htWauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWauStone(on root: SCNNode) {
        if root.childNode(withName: "htWauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWauSoil(on root: SCNNode) {
        if root.childNode(withName: "htWauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWauCloth(on root: SCNNode) {
        if root.childNode(withName: "htWauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWauBase(on root: SCNNode) {
        if root.childNode(withName: "htWauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWauShadow(on root: SCNNode) {
        if root.childNode(withName: "htWauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWauShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
