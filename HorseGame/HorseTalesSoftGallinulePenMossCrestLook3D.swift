import SceneKit
import UIKit

/// Soft HT SoftGallinulePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGallinulePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNXBlooms(on: root)
        addBNXStems(on: root)
        addBNXLeaves(on: root)
        addBNXBees(on: root)
        addBNXDew(on: root)
        addBNXGrass(on: root)
        addBNXButterfly(on: root)
        addBNXStone(on: root)
        addBNXSoil(on: root)
        addBNXCloth(on: root)
        addBNXBase(on: root)
        addBNXShadow(on: root)
        polishSoftGallinulePenMossCrestMaterials(on: root)
    }

    private static func addBNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGallinulePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNXStems(on root: SCNNode) {
        if root.childNode(withName: "htBNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGallinulePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGallinulePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNXBees(on root: SCNNode) {
        if root.childNode(withName: "htBNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGallinulePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNXDew(on root: SCNNode) {
        if root.childNode(withName: "htBNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGallinulePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGallinulePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGallinulePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNXStone(on root: SCNNode) {
        if root.childNode(withName: "htBNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGallinulePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinulePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinulePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNXBase(on root: SCNNode) {
        if root.childNode(withName: "htBNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinulePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGallinulePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGallinulePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
