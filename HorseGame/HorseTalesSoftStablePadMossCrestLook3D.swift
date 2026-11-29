import SceneKit
import UIKit

/// Soft HT SoftStablePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStablePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRIBlooms(on: root)
        addGRIStems(on: root)
        addGRILeaves(on: root)
        addGRIBees(on: root)
        addGRIDew(on: root)
        addGRIGrass(on: root)
        addGRIButterfly(on: root)
        addGRIStone(on: root)
        addGRISoil(on: root)
        addGRICloth(on: root)
        addGRIBase(on: root)
        addGRIShadow(on: root)
        polishSoftStablePadMossCrestMaterials(on: root)
    }

    private static func addGRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStablePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRIStems(on root: SCNNode) {
        if root.childNode(withName: "htGRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStablePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStablePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRIBees(on root: SCNNode) {
        if root.childNode(withName: "htGRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStablePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRIDew(on root: SCNNode) {
        if root.childNode(withName: "htGRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStablePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStablePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStablePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRIStone(on root: SCNNode) {
        if root.childNode(withName: "htGRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStablePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRISoil(on root: SCNNode) {
        if root.childNode(withName: "htGRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStablePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRICloth(on root: SCNNode) {
        if root.childNode(withName: "htGRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStablePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRIBase(on root: SCNNode) {
        if root.childNode(withName: "htGRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStablePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStablePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStablePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
