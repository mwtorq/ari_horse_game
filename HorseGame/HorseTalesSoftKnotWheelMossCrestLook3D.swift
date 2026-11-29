import SceneKit
import UIKit

/// Soft HT SoftKnotWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnotWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJMBlooms(on: root)
        addDJMStems(on: root)
        addDJMLeaves(on: root)
        addDJMBees(on: root)
        addDJMDew(on: root)
        addDJMGrass(on: root)
        addDJMButterfly(on: root)
        addDJMStone(on: root)
        addDJMSoil(on: root)
        addDJMCloth(on: root)
        addDJMBase(on: root)
        addDJMShadow(on: root)
        polishSoftKnotWheelMossCrestMaterials(on: root)
    }

    private static func addDJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnotWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJMStems(on root: SCNNode) {
        if root.childNode(withName: "htDJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnotWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnotWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJMBees(on root: SCNNode) {
        if root.childNode(withName: "htDJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnotWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJMDew(on root: SCNNode) {
        if root.childNode(withName: "htDJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnotWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnotWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnotWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJMStone(on root: SCNNode) {
        if root.childNode(withName: "htDJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnotWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKnotWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKnotWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJMBase(on root: SCNNode) {
        if root.childNode(withName: "htDJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKnotWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKnotWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnotWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
