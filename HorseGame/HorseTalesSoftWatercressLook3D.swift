import SceneKit
import UIKit

/// Soft HT SoftWatercress accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatercressLook3D {

    static func applyAll(on root: SCNNode) {
        addWcrBlooms(on: root)
        addWcrStems(on: root)
        addWcrLeaves(on: root)
        addWcrBees(on: root)
        addWcrDew(on: root)
        addWcrGrass(on: root)
        addWcrButterfly(on: root)
        addWcrStone(on: root)
        addWcrSoil(on: root)
        addWcrCloth(on: root)
        addWcrBase(on: root)
        addWcrShadow(on: root)
        polishSoftWatercressMaterials(on: root)
    }

    private static func addWcrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWcrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatercressBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcrStems(on root: SCNNode) {
        if root.childNode(withName: "htWcrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatercressStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWcrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWcrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatercressLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWcrBees(on root: SCNNode) {
        if root.childNode(withName: "htWcrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatercressBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcrDew(on root: SCNNode) {
        if root.childNode(withName: "htWcrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatercressDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWcrGrass(on root: SCNNode) {
        if root.childNode(withName: "htWcrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatercressGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWcrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWcrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatercressButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWcrStone(on root: SCNNode) {
        if root.childNode(withName: "htWcrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatercressStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWcrSoil(on root: SCNNode) {
        if root.childNode(withName: "htWcrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatercressSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcrCloth(on root: SCNNode) {
        if root.childNode(withName: "htWcrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatercressCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcrBase(on root: SCNNode) {
        if root.childNode(withName: "htWcrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatercressBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWcrShadow(on root: SCNNode) {
        if root.childNode(withName: "htWcrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWcrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWatercressShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatercressMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
