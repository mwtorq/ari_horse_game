import SceneKit
import UIKit

/// Soft HT SoftHelmetClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICXBlooms(on: root)
        addICXStems(on: root)
        addICXLeaves(on: root)
        addICXBees(on: root)
        addICXDew(on: root)
        addICXGrass(on: root)
        addICXButterfly(on: root)
        addICXStone(on: root)
        addICXSoil(on: root)
        addICXCloth(on: root)
        addICXBase(on: root)
        addICXShadow(on: root)
        polishSoftHelmetClothMossCrestMaterials(on: root)
    }

    private static func addICXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICXStems(on root: SCNNode) {
        if root.childNode(withName: "htICXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICXBees(on root: SCNNode) {
        if root.childNode(withName: "htICXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICXDew(on root: SCNNode) {
        if root.childNode(withName: "htICXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICXGrass(on root: SCNNode) {
        if root.childNode(withName: "htICXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICXStone(on root: SCNNode) {
        if root.childNode(withName: "htICXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICXSoil(on root: SCNNode) {
        if root.childNode(withName: "htICXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICXCloth(on root: SCNNode) {
        if root.childNode(withName: "htICXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICXBase(on root: SCNNode) {
        if root.childNode(withName: "htICXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICXShadow(on root: SCNNode) {
        if root.childNode(withName: "htICXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
