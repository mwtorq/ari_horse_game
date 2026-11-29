import SceneKit
import UIKit

/// Soft HT SoftSaddleCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYIBlooms(on: root)
        addAYIStems(on: root)
        addAYILeaves(on: root)
        addAYIBees(on: root)
        addAYIDew(on: root)
        addAYIGrass(on: root)
        addAYIButterfly(on: root)
        addAYIStone(on: root)
        addAYISoil(on: root)
        addAYICloth(on: root)
        addAYIBase(on: root)
        addAYIShadow(on: root)
        polishSoftSaddleCoverMossCrestMaterials(on: root)
    }

    private static func addAYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYIStems(on root: SCNNode) {
        if root.childNode(withName: "htAYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYIBees(on root: SCNNode) {
        if root.childNode(withName: "htAYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYIDew(on root: SCNNode) {
        if root.childNode(withName: "htAYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYIStone(on root: SCNNode) {
        if root.childNode(withName: "htAYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYISoil(on root: SCNNode) {
        if root.childNode(withName: "htAYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYICloth(on root: SCNNode) {
        if root.childNode(withName: "htAYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYIBase(on root: SCNNode) {
        if root.childNode(withName: "htAYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
