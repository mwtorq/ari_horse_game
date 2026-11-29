import SceneKit
import UIKit

/// Soft HT SoftWeldingMagnetBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingMagnetBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUUBlooms(on: root)
        addEUUStems(on: root)
        addEUULeaves(on: root)
        addEUUBees(on: root)
        addEUUDew(on: root)
        addEUUGrass(on: root)
        addEUUButterfly(on: root)
        addEUUStone(on: root)
        addEUUSoil(on: root)
        addEUUCloth(on: root)
        addEUUBase(on: root)
        addEUUShadow(on: root)
        polishSoftWeldingMagnetBodyMossCrestMaterials(on: root)
    }

    private static func addEUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingMagnetBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUUStems(on root: SCNNode) {
        if root.childNode(withName: "htEUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingMagnetBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingMagnetBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUUBees(on root: SCNNode) {
        if root.childNode(withName: "htEUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingMagnetBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUUDew(on root: SCNNode) {
        if root.childNode(withName: "htEUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingMagnetBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingMagnetBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingMagnetBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUUStone(on root: SCNNode) {
        if root.childNode(withName: "htEUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingMagnetBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingMagnetBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingMagnetBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUUBase(on root: SCNNode) {
        if root.childNode(withName: "htEUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingMagnetBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingMagnetBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingMagnetBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
