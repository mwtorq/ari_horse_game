import SceneKit
import UIKit

/// Soft HT SoftHelmetRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICUBlooms(on: root)
        addICUStems(on: root)
        addICULeaves(on: root)
        addICUBees(on: root)
        addICUDew(on: root)
        addICUGrass(on: root)
        addICUButterfly(on: root)
        addICUStone(on: root)
        addICUSoil(on: root)
        addICUCloth(on: root)
        addICUBase(on: root)
        addICUShadow(on: root)
        polishSoftHelmetRackBarnMossCrestMaterials(on: root)
    }

    private static func addICUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICUStems(on root: SCNNode) {
        if root.childNode(withName: "htICUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICULeaves(on root: SCNNode) {
        if root.childNode(withName: "htICULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICUBees(on root: SCNNode) {
        if root.childNode(withName: "htICUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICUDew(on root: SCNNode) {
        if root.childNode(withName: "htICUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICUGrass(on root: SCNNode) {
        if root.childNode(withName: "htICUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICUStone(on root: SCNNode) {
        if root.childNode(withName: "htICUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICUSoil(on root: SCNNode) {
        if root.childNode(withName: "htICUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICUCloth(on root: SCNNode) {
        if root.childNode(withName: "htICUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICUBase(on root: SCNNode) {
        if root.childNode(withName: "htICUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICUShadow(on root: SCNNode) {
        if root.childNode(withName: "htICUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelmetRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
