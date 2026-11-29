import SceneKit
import UIKit

/// Soft HT SoftWinterVetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterVetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAASBlooms(on: root)
        addAASStems(on: root)
        addAASLeaves(on: root)
        addAASBees(on: root)
        addAASDew(on: root)
        addAASGrass(on: root)
        addAASButterfly(on: root)
        addAASStone(on: root)
        addAASSoil(on: root)
        addAASCloth(on: root)
        addAASBase(on: root)
        addAASShadow(on: root)
        polishSoftWinterVetchMossCrestMaterials(on: root)
    }

    private static func addAASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterVetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAASStems(on root: SCNNode) {
        if root.childNode(withName: "htAASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterVetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterVetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAASBees(on root: SCNNode) {
        if root.childNode(withName: "htAASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterVetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAASDew(on root: SCNNode) {
        if root.childNode(withName: "htAASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterVetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAASGrass(on root: SCNNode) {
        if root.childNode(withName: "htAASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterVetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterVetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAASStone(on root: SCNNode) {
        if root.childNode(withName: "htAASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterVetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAASSoil(on root: SCNNode) {
        if root.childNode(withName: "htAASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterVetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAASCloth(on root: SCNNode) {
        if root.childNode(withName: "htAASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterVetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAASBase(on root: SCNNode) {
        if root.childNode(withName: "htAASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterVetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAASShadow(on root: SCNNode) {
        if root.childNode(withName: "htAASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAASShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterVetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterVetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
