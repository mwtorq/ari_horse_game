import SceneKit
import UIKit

/// Soft HT SoftEDTATubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEDTATubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLEBlooms(on: root)
        addCLEStems(on: root)
        addCLELeaves(on: root)
        addCLEBees(on: root)
        addCLEDew(on: root)
        addCLEGrass(on: root)
        addCLEButterfly(on: root)
        addCLEStone(on: root)
        addCLESoil(on: root)
        addCLECloth(on: root)
        addCLEBase(on: root)
        addCLEShadow(on: root)
        polishSoftEDTATubeMossCrestMaterials(on: root)
    }

    private static func addCLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEDTATubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLEStems(on root: SCNNode) {
        if root.childNode(withName: "htCLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEDTATubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEDTATubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLEBees(on root: SCNNode) {
        if root.childNode(withName: "htCLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEDTATubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLEDew(on root: SCNNode) {
        if root.childNode(withName: "htCLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEDTATubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEDTATubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEDTATubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLEStone(on root: SCNNode) {
        if root.childNode(withName: "htCLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEDTATubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLESoil(on root: SCNNode) {
        if root.childNode(withName: "htCLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEDTATubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLECloth(on root: SCNNode) {
        if root.childNode(withName: "htCLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEDTATubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLEBase(on root: SCNNode) {
        if root.childNode(withName: "htCLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEDTATubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEDTATubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEDTATubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
