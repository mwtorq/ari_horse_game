import SceneKit
import UIKit

/// Soft HT SoftLynchPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLynchPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQCBlooms(on: root)
        addCQCStems(on: root)
        addCQCLeaves(on: root)
        addCQCBees(on: root)
        addCQCDew(on: root)
        addCQCGrass(on: root)
        addCQCButterfly(on: root)
        addCQCStone(on: root)
        addCQCSoil(on: root)
        addCQCCloth(on: root)
        addCQCBase(on: root)
        addCQCShadow(on: root)
        polishSoftLynchPinMossCrestMaterials(on: root)
    }

    private static func addCQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLynchPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQCStems(on root: SCNNode) {
        if root.childNode(withName: "htCQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLynchPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLynchPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQCBees(on root: SCNNode) {
        if root.childNode(withName: "htCQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLynchPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQCDew(on root: SCNNode) {
        if root.childNode(withName: "htCQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLynchPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLynchPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLynchPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQCStone(on root: SCNNode) {
        if root.childNode(withName: "htCQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLynchPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLynchPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLynchPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQCBase(on root: SCNNode) {
        if root.childNode(withName: "htCQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLynchPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLynchPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLynchPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
