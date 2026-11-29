import SceneKit
import UIKit

/// Soft HT SoftToolBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToolBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYCBlooms(on: root)
        addCYCStems(on: root)
        addCYCLeaves(on: root)
        addCYCBees(on: root)
        addCYCDew(on: root)
        addCYCGrass(on: root)
        addCYCButterfly(on: root)
        addCYCStone(on: root)
        addCYCSoil(on: root)
        addCYCCloth(on: root)
        addCYCBase(on: root)
        addCYCShadow(on: root)
        polishSoftToolBagMossCrestMaterials(on: root)
    }

    private static func addCYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softToolBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYCStems(on root: SCNNode) {
        if root.childNode(withName: "htCYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softToolBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softToolBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYCBees(on root: SCNNode) {
        if root.childNode(withName: "htCYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softToolBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYCDew(on root: SCNNode) {
        if root.childNode(withName: "htCYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softToolBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softToolBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softToolBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYCStone(on root: SCNNode) {
        if root.childNode(withName: "htCYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softToolBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToolBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToolBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYCBase(on root: SCNNode) {
        if root.childNode(withName: "htCYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToolBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softToolBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToolBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
