import SceneKit
import UIKit

/// Soft HT SoftAnvilHornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnvilHornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYCBlooms(on: root)
        addEYCStems(on: root)
        addEYCLeaves(on: root)
        addEYCBees(on: root)
        addEYCDew(on: root)
        addEYCGrass(on: root)
        addEYCButterfly(on: root)
        addEYCStone(on: root)
        addEYCSoil(on: root)
        addEYCCloth(on: root)
        addEYCBase(on: root)
        addEYCShadow(on: root)
        polishSoftAnvilHornMossCrestMaterials(on: root)
    }

    private static func addEYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnvilHornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYCStems(on root: SCNNode) {
        if root.childNode(withName: "htEYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnvilHornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnvilHornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYCBees(on root: SCNNode) {
        if root.childNode(withName: "htEYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnvilHornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYCDew(on root: SCNNode) {
        if root.childNode(withName: "htEYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnvilHornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnvilHornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnvilHornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYCStone(on root: SCNNode) {
        if root.childNode(withName: "htEYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnvilHornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnvilHornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnvilHornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYCBase(on root: SCNNode) {
        if root.childNode(withName: "htEYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnvilHornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnvilHornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnvilHornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
