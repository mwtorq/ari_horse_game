import SceneKit
import UIKit

/// Soft HT SoftPorchRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPorchRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLaeBlooms(on: root)
        addLaeStems(on: root)
        addLaeLeaves(on: root)
        addLaeBees(on: root)
        addLaeDew(on: root)
        addLaeGrass(on: root)
        addLaeButterfly(on: root)
        addLaeStone(on: root)
        addLaeSoil(on: root)
        addLaeCloth(on: root)
        addLaeBase(on: root)
        addLaeShadow(on: root)
        polishSoftPorchRailMossCrestMaterials(on: root)
    }

    private static func addLaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPorchRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaeStems(on root: SCNNode) {
        if root.childNode(withName: "htLaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPorchRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPorchRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLaeBees(on root: SCNNode) {
        if root.childNode(withName: "htLaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPorchRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaeDew(on root: SCNNode) {
        if root.childNode(withName: "htLaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPorchRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htLaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPorchRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPorchRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLaeStone(on root: SCNNode) {
        if root.childNode(withName: "htLaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPorchRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htLaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htLaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaeBase(on root: SCNNode) {
        if root.childNode(withName: "htLaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htLaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLaeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPorchRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
