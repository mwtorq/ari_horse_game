import SceneKit
import UIKit

/// Soft HT SoftStableAisleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableAisleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQIBlooms(on: root)
        addGQIStems(on: root)
        addGQILeaves(on: root)
        addGQIBees(on: root)
        addGQIDew(on: root)
        addGQIGrass(on: root)
        addGQIButterfly(on: root)
        addGQIStone(on: root)
        addGQISoil(on: root)
        addGQICloth(on: root)
        addGQIBase(on: root)
        addGQIShadow(on: root)
        polishSoftStableAisleMossCrestMaterials(on: root)
    }

    private static func addGQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableAisleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQIStems(on root: SCNNode) {
        if root.childNode(withName: "htGQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableAisleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableAisleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQIBees(on root: SCNNode) {
        if root.childNode(withName: "htGQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableAisleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQIDew(on root: SCNNode) {
        if root.childNode(withName: "htGQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableAisleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableAisleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableAisleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQIStone(on root: SCNNode) {
        if root.childNode(withName: "htGQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableAisleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQISoil(on root: SCNNode) {
        if root.childNode(withName: "htGQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableAisleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQICloth(on root: SCNNode) {
        if root.childNode(withName: "htGQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableAisleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQIBase(on root: SCNNode) {
        if root.childNode(withName: "htGQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableAisleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableAisleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableAisleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
