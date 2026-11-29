import SceneKit
import UIKit

/// Soft HT SoftFencePostWoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencePostWoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXCBlooms(on: root)
        addFXCStems(on: root)
        addFXCLeaves(on: root)
        addFXCBees(on: root)
        addFXCDew(on: root)
        addFXCGrass(on: root)
        addFXCButterfly(on: root)
        addFXCStone(on: root)
        addFXCSoil(on: root)
        addFXCCloth(on: root)
        addFXCBase(on: root)
        addFXCShadow(on: root)
        polishSoftFencePostWoodMossCrestMaterials(on: root)
    }

    private static func addFXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencePostWoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXCStems(on root: SCNNode) {
        if root.childNode(withName: "htFXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencePostWoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencePostWoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXCBees(on root: SCNNode) {
        if root.childNode(withName: "htFXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencePostWoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXCDew(on root: SCNNode) {
        if root.childNode(withName: "htFXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencePostWoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencePostWoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencePostWoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXCStone(on root: SCNNode) {
        if root.childNode(withName: "htFXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencePostWoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFencePostWoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFencePostWoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXCBase(on root: SCNNode) {
        if root.childNode(withName: "htFXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFencePostWoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFencePostWoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencePostWoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
