import SceneKit
import UIKit

/// Soft HT SoftFalconBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalconBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJXBlooms(on: root)
        addBJXStems(on: root)
        addBJXLeaves(on: root)
        addBJXBees(on: root)
        addBJXDew(on: root)
        addBJXGrass(on: root)
        addBJXButterfly(on: root)
        addBJXStone(on: root)
        addBJXSoil(on: root)
        addBJXCloth(on: root)
        addBJXBase(on: root)
        addBJXShadow(on: root)
        polishSoftFalconBoxMossCrestMaterials(on: root)
    }

    private static func addBJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalconBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJXStems(on root: SCNNode) {
        if root.childNode(withName: "htBJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalconBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalconBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJXBees(on root: SCNNode) {
        if root.childNode(withName: "htBJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalconBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJXDew(on root: SCNNode) {
        if root.childNode(withName: "htBJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalconBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalconBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalconBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJXStone(on root: SCNNode) {
        if root.childNode(withName: "htBJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalconBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFalconBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFalconBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJXBase(on root: SCNNode) {
        if root.childNode(withName: "htBJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFalconBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFalconBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalconBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
