import SceneKit
import UIKit

/// Soft HT SoftMotorOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMotorOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTEBlooms(on: root)
        addCTEStems(on: root)
        addCTELeaves(on: root)
        addCTEBees(on: root)
        addCTEDew(on: root)
        addCTEGrass(on: root)
        addCTEButterfly(on: root)
        addCTEStone(on: root)
        addCTESoil(on: root)
        addCTECloth(on: root)
        addCTEBase(on: root)
        addCTEShadow(on: root)
        polishSoftMotorOilMossCrestMaterials(on: root)
    }

    private static func addCTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMotorOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTEStems(on root: SCNNode) {
        if root.childNode(withName: "htCTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMotorOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMotorOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTEBees(on root: SCNNode) {
        if root.childNode(withName: "htCTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMotorOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTEDew(on root: SCNNode) {
        if root.childNode(withName: "htCTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMotorOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMotorOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMotorOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTEStone(on root: SCNNode) {
        if root.childNode(withName: "htCTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMotorOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTESoil(on root: SCNNode) {
        if root.childNode(withName: "htCTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMotorOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTECloth(on root: SCNNode) {
        if root.childNode(withName: "htCTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMotorOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTEBase(on root: SCNNode) {
        if root.childNode(withName: "htCTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMotorOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMotorOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMotorOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
